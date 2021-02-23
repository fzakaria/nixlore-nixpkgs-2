From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 13:52:56 +0000
Message-ID: <114049.rc581051442@nixpkgs.nixlore.dev>
In-Reply-To: <114049.rc580848456@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.rc580848456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r581051442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    requests
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pbalogh77/fiblary";
> +    license = licenses.asl20;
> +    description = "Fibaro Home Center API Python Library";

Homepage is better as first argument, followed by description + longDescription, and the others being alphabetically sorted. This is the most natural reading.
