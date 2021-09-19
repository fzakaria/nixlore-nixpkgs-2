From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligolo-ng: init at 0.1
Date: Sun, 19 Sep 2021 21:15:15 +0000
Message-ID: <138469.rc711804090@nixpkgs.nixlore.dev>
In-Reply-To: <138469.rc711697025@nixpkgs.nixlore.dev>
References: <138469@nixpkgs.nixlore.dev> <138469.rc711697025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138469#discussion_r711804090
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ligolo-ng/default.nix b/pkgs/tools/networking/ligolo-ng/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  doCheck = false; # tests require network access
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tnpitsecurity/ligolo-ng";
> +    description = "A tunneling/pivoting tool that uses a TUN interface";
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

Thanks, fixed.
