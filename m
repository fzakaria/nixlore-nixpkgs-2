From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sat, 31 Oct 2020 23:46:50 +0000
Message-ID: <102265.rc515554187@nixpkgs.nixlore.dev>
In-Reply-To: <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515554187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "03alrfy7axq64k9lrs14afc0m6zn5gr5glhgx9i2r1yam7wdmz5c";
> +  };
> +
> +  buildInputs = [
> +    poco
> +    pkgconfig
> +  ] ++ (with gnome2; [
> +    gtkmm

Also, is it not possible to build the app against `gtkmm3`? GTK 2 and libglade has been deprecated for ages.
