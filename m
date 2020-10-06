From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: init at 1.6.1
Date: Tue, 06 Oct 2020 08:50:06 +0000
Message-ID: <93226.rc500110750@nixpkgs.nixlore.dev>
In-Reply-To: <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
References: <93226@nixpkgs.nixlore.dev> <93226.patch.dc19e3be0c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93226#discussion_r500110750
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://docs.gerbera.io/;
> +    repositories.git = https://github.com/gerbera/gerbera;
> +    description = "UPnP Media Server for 2020";
> +    longDescription = ''
> +Stream your digital media through your home network and consume it on all kinds

Should be indented (the indentation will be stripped).
