From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.5.2 -> 1.6.0-prerelease and to rPackages.nanonext dependencies
Date: Mon, 06 Feb 2023 22:13:46 +0000
Message-ID: <212537.rc1097975046@nixpkgs.nixlore.dev>
In-Reply-To: <212537.patch.67e898c12e0d@nixpkgs.nixlore.dev>
References: <212537@nixpkgs.nixlore.dev> <212537.patch.67e898c12e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212537#discussion_r1097975046
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
> @@ -2,13 +2,14 @@
> [...]
> +  version = "1.6.0-prerelease";
>  
>    src = fetchFromGitHub {
>      owner = "nanomsg";
>      repo = "nng";
> -    rev = "v${version}";
> -    sha256 = "sha256-qbjMLpPk5FxH710Mf8AIraY0mERbaxVVhTT94W0EV+k=";
> +    #rev = "v${version}";

```suggestion
```
