From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 29 Dec 2020 04:01:05 +0000
Message-ID: <96838.rc549559803@nixpkgs.nixlore.dev>
In-Reply-To: <96838.patch.19da7dcc2f46@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.patch.19da7dcc2f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r549559803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpdscheduler/default.nix b/pkgs/applications/audio/mpdscheduler/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  name = "${pname}-${rev}";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "AberDerBart";
> +    repo = "mpdscheduler";
> +    sha256 = "1fxc416h1hisf3rdnk3h488hbapkmdpxhladbc0v6spgp6ck9y6s";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "AberDerBart";
    repo = "mpdscheduler";#
    rev = "v${version}";
    sha256 = "1fxc416h1hisf3rdnk3h488hbapkmdpxhladbc0v6spgp6ck9y6s";
  };
```
