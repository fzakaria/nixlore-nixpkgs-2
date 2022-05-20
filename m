From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: init at 0.4.0
Date: Fri, 20 May 2022 09:54:37 +0000
Message-ID: <170927.rc877964595@nixpkgs.nixlore.dev>
In-Reply-To: <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
References: <170927@nixpkgs.nixlore.dev> <170927.patch.3654935a3ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170927#discussion_r877964595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/0.4.nix b/pkgs/development/libraries/libdwarf/0.4.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  configureFlags = [ "--enable-shared" "--disable-nonshared" ];
> +
> +  buildInputs = [ libelf zlib ];
> +
> +  meta = {
> +    homepage = "https://www.prevanders.net/dwarf.html";

Can you link https://github.com/davea42/libdwarf-code ? I can't easily find the github repo from the 90s website.
