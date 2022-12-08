From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fead: init at 0.1.3
Date: Thu, 08 Dec 2022 18:43:25 +0000
Message-ID: <200297.rc1043702036@nixpkgs.nixlore.dev>
In-Reply-To: <200297.patch.1c3dea1aebc8@nixpkgs.nixlore.dev>
References: <200297@nixpkgs.nixlore.dev> <200297.patch.1c3dea1aebc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200297#discussion_r1043702036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fead/default.nix b/pkgs/applications/misc/fead/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs src/fead.py
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  dontPatchShebangs = true;

Is there a particular reason why we want this?
