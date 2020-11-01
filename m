From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sun, 01 Nov 2020 22:32:12 +0000
Message-ID: <102265.rc515681210@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515554187@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515554187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515681210
X-GitHub-Login: bburdette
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

Ok I fixed all the things but not this.  If its really a deal breaker I'll see what I can do.
