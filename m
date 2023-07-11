From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Tue, 11 Jul 2023 09:32:23 +0000
Message-ID: <241537.rc1259474536@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257389707@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257389707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1259474536
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  disabledTestPaths = [
> +    "orangecanvas/canvas/items/tests/test_graphicstextitem.py"
> +  ];
> +
> +  meta = {
> +    description = "Orange framework for building graphical user interfaces for editing workflows";
> +    homepage = "https://github.com/pavlin-policar/openTSNE";
> +    license = [ lib.licenses.bsd3 ];

Both the homepage and the license are from openTSNE.
