From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rain: init at 1.2.0
Date: Fri, 12 Aug 2022 15:13:05 +0000
Message-ID: <182351.rc944565820@nixpkgs.nixlore.dev>
In-Reply-To: <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
References: <182351@nixpkgs.nixlore.dev> <182351.patch.214c291f5564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182351#discussion_r944565820
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rain/default.nix b/pkgs/development/tools/rain/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = rain;
> +    command = "rain --version";
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "A development workflow tool for working with AWS CloudFormation.";

```suggestion
    description = "A development workflow tool for working with AWS CloudFormation";
```
