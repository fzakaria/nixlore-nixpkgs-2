From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saw: init at 0.2.2
Date: Sun, 03 Apr 2022 00:39:34 +0000
Message-ID: <166956.rc841135187@nixpkgs.nixlore.dev>
In-Reply-To: <166956.patch.a04d893ab737@nixpkgs.nixlore.dev>
References: <166956@nixpkgs.nixlore.dev> <166956.patch.a04d893ab737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166956#discussion_r841135187
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/saw/default.nix b/pkgs/tools/admin/saw/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  passthru.tests.version = testVersion {
> +    package = saw;
> +    command = "saw version";
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "Fast, multi-purpose tool for AWS CloudWatch Logs.";

```suggestion
    description = "Fast, multi-purpose tool for AWS CloudWatch Logs";
```
