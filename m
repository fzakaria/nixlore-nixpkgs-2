From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Thu, 01 Oct 2020 21:27:43 +0000
Message-ID: <96553.rc498521969@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r498521969
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.2.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "code.videolan.org";
> +    owner = "videolan";
> +    repo = pname;
> +    # rev = version; FIXME: uncomment in next release
> +    rev = "1kb9crfqib0npiyjk4zb63zqlzbhqm35nz8nafsvdjd71qbd2amp"; # 0.2.7 with build fixes

Copy-paste error?
```suggestion
    rev = "c14938692b313b5ba953543fd94fd1cad0eeef18"; # 0.2.7 with build fixes
```
