From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 14:14:13 +0000
Message-ID: <209034.rc1061524020@nixpkgs.nixlore.dev>
In-Reply-To: <209034.rc1061522290@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev> <209034.rc1061522290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#discussion_r1061524020
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ov/default.nix b/pkgs/tools/text/ov/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "tail"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Feature-rich terminal-based text viewer";
> +    homepage = "https://noborus.github.io/ov";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

You don't need to have a Darwin to test, you can relax the platform constraint and let CI/reviewers do it for you.
If it's broken, we would restrain the platform or mark it as broken on that platform.
