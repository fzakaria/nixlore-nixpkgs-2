From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goflow: init at 3.4.3
Date: Sat, 05 Mar 2022 20:04:45 +0000
Message-ID: <162746.rc820143047@nixpkgs.nixlore.dev>
In-Reply-To: <162746.patch.90844906317c@nixpkgs.nixlore.dev>
References: <162746@nixpkgs.nixlore.dev> <162746.patch.90844906317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162746#discussion_r820143047
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow/default.nix b/pkgs/tools/networking/goflow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-Upxeik2Db7XjPCooCjvBINiAw6Nq+i7oMo9nbG8ecDs=";
> +  };
> +
> +  doCheck = false;
> +  vendorSha256 = "sha256-fOlfVI8v7KqNSRhAPlZBSHKfZRlCbCgjnMV/6bsqDhg=";
> +
> +  meta = with lib; {
> +    description = "This application is a NetFlow/IPFIX/sFlow collector in Go.";

```suggestion
    description = "A NetFlow/IPFIX/sFlow collector in Go";
```
`This application` is kind of unecessary even if it's in the project's readme. Also [no periods at the end](https://nixos.org/manual/nixpkgs/stable/#var-meta-description).
