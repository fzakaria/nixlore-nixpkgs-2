From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 08 Aug 2022 13:52:34 +0000
Message-ID: <185664.rc940268224@nixpkgs.nixlore.dev>
In-Reply-To: <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r940268224
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/colemak-dh/default.nix b/pkgs/data/misc/colemak-dh/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +
> +  meta = with lib; {
> +    homepage = "https://colemakmods.github.io/mod-dh";
> +    description = "A Colemak mod for more comfortable typing";
> +    license = licenses.publicDomain;
> +    platforms = platforms.all;

Wouldn't something like `platforms.linux` make more sense?
