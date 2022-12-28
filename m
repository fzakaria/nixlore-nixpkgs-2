From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raider: init at 1.3.1
Date: Wed, 28 Dec 2022 19:42:03 +0000
Message-ID: <208136.rc1058554160@nixpkgs.nixlore.dev>
In-Reply-To: <208136.rc1058550033@nixpkgs.nixlore.dev>
References: <208136@nixpkgs.nixlore.dev> <208136.rc1058550033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208136#discussion_r1058554160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
> +  meta = with lib; {
> +    description = "Securely delete your files";
> +    homepage = "https://apps.gnome.org/de/app/com.github.ADBeveridge.Raider";
> +    license = licenses.gpl3;

> homepage = "https://apps.gnome.org/de/app/com.github.ADBeveridge.Raider";

It's a bad URL: `We are sorry. But the page you are looking for is not available.`
