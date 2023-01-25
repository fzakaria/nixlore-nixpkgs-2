From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsocket: init at 1.4.39
Date: Wed, 25 Jan 2023 04:41:07 +0000
Message-ID: <212339.rc1086199234@nixpkgs.nixlore.dev>
In-Reply-To: <212339.patch.dae7d8f1cabc@nixpkgs.nixlore.dev>
References: <212339@nixpkgs.nixlore.dev> <212339.patch.dae7d8f1cabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212339#discussion_r1086199234
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gsocket/default.nix b/pkgs/tools/networking/gsocket/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  dontDisableStatic = true;
> +
> +  meta = with lib; {
> +    description = "Connect like there is no firewall, securely";
> +    homepage = "https://www.gsocket.io";
> +    license = licenses.bsd2;
> +    platforms = platforms.unix;
> +    maintainers = [maintainers.msm];

Could use `nixpkgs-fmt` to make it look better. e.g `maintainers = [ maintainers.msm ];`
