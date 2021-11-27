From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teapot: init at 2.3.0
Date: Sat, 27 Nov 2021 15:02:02 +0000
Message-ID: <147440.rc757789676@nixpkgs.nixlore.dev>
In-Reply-To: <147440.rc757504156@nixpkgs.nixlore.dev>
References: <147440@nixpkgs.nixlore.dev> <147440.rc757504156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147440#discussion_r757789676
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/teapot/default.nix b/pkgs/applications/office/teapot/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      since it breaks compatibility with the usual notions of big spreadsheet
> +      packages, it can also throw old syntactic cruft over board which many
> +      spreadsheets still inherit from the days of VisiCalc on ancient CP/M
> +      systems.
> +    '';
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.unix;

I don't like to use default values here in standalone programs.
Then only sensible places to "go with default" are packagesets like `rubyPackages`, `pythonPackages` etc.
