From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: init at 8.0
Date: Sun, 31 Jan 2021 13:58:04 +0000
Message-ID: <111416.rc567430463@nixpkgs.nixlore.dev>
In-Reply-To: <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
References: <111416@nixpkgs.nixlore.dev> <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111416#discussion_r567430463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "matlo";
> +    repo = "GIMX";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "0265gg6q7ymg76fb4pjrfdwjd280b3zzry96qy92w0h411slph85";
> +  };
> +
> +  gimx-config = fetchFromGitHub {

Please move this into a let in.
