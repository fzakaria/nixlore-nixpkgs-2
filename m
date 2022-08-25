From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Thu, 25 Aug 2022 08:38:52 +0000
Message-ID: <186894.rc954673635@nixpkgs.nixlore.dev>
In-Reply-To: <186894.rc953200346@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.rc953200346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r954673635
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      meta = {
> +        homepage = "https://github.com/mr-karan/doggo";
> +        description = "Command-line DNS Client for Humans. Written in Golang";
> +        longDescription = ''
> +          doggo is a modern command-line DNS client (like dig) written in Golang.
> +          It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
> +        '';
> +        license = licenses.gpl3Only;

Yes good point, I asked the repo owner.
