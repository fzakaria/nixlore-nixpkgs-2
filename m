From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-pass: init at 1.2.0
Date: Tue, 27 Apr 2021 19:49:37 +0000
Message-ID: <120770.rc621551063@nixpkgs.nixlore.dev>
In-Reply-To: <120770.rc621114931@nixpkgs.nixlore.dev>
References: <120770@nixpkgs.nixlore.dev> <120770.rc621114931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120770#discussion_r621551063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/plasma-pass/default.nix b/pkgs/tools/security/plasma-pass/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +
> +  meta = with lib; {
> +    description = "A Plasma applet to access passwords from pass, the standard UNIX password manager";
> +    homepage = "https://github.com/KDE/plasma-pass";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ matthiasbeyer ];

> Nobody did. There's the Signed-off-by line in the patch. Case closed.

Anyone can add this. I can also submit a patch in your name with that line.

> I think you misspelled "free software" there.

Well, of course you could do that but we do not accept users adding other people as maintainers for obvious reasons.
