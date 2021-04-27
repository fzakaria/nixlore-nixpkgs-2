From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-pass: init at 1.2.0
Date: Tue, 27 Apr 2021 12:30:07 +0000
Message-ID: <120770.rc621160775@nixpkgs.nixlore.dev>
In-Reply-To: <120770.rc621114931@nixpkgs.nixlore.dev>
References: <120770@nixpkgs.nixlore.dev> <120770.rc621114931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120770#discussion_r621160775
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

That's wrong. Someone can't just forward someones patch to nixpkgs from some other repo without consent of the author/maintainer. If you are opening this with your 2nd GitHub account please make this clear somewhere.

If this behavior would be allowed then packages could be associated to maintainers which never agreed with that and create a false hint to someone who is interested in the package.

You clearly have access to a GitHub account, so please use it to add packages/maintainerships you want to have in nixpkgs instead of proxying over 2 conners.
