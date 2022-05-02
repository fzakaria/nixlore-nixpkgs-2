From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gof5: init at 0.1.4
Date: Mon, 02 May 2022 08:01:15 +0000
Message-ID: <169422.rc862658171@nixpkgs.nixlore.dev>
In-Reply-To: <169422.patch.9dba3bd02551@nixpkgs.nixlore.dev>
References: <169422@nixpkgs.nixlore.dev> <169422.patch.9dba3bd02551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169422#discussion_r862658171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gof5/default.nix b/pkgs/tools/networking/gof5/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Open Source F5 BIG-IP VPN client for Linux, MacOS, FreeBSD and Windows";
> +    homepage = "https://github.com/kayrus/gof5";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ leixb ];
> +    platforms = platforms.all;

buildGoModule already sets Linux + Darwin.
