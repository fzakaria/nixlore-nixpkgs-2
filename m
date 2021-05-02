From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickbms: init at 0.11.0
Date: Sun, 02 May 2021 18:15:35 +0000
Message-ID: <121523.rc624734267@nixpkgs.nixlore.dev>
In-Reply-To: <121523.rc624731292@nixpkgs.nixlore.dev>
References: <121523@nixpkgs.nixlore.dev> <121523.rc624731292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121523#discussion_r624734267
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/quickbms/default.nix b/pkgs/tools/archivers/quickbms/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ bzip2 lzo openssl zlib ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Universal script based file extractor and reimporter";
> +    homepage = "https://aluigi.altervista.org/quickbms.htm";
> +    license = licenses.gpl2Only;

Fixed, thanks for pointing that out!
