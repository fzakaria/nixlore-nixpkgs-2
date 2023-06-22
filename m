From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Thu, 22 Jun 2023 08:06:59 +0000
Message-ID: <235802.rc1238160827@nixpkgs.nixlore.dev>
In-Reply-To: <235802.rc1235136343@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.rc1235136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1238160827
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinter-loop/default.nix b/pkgs/development/python-modules/async-tkinter-loop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python3Packages.tkinter

I have confirmed that it can build on darwin with python310.
The CI failure is caused by factors other than this PR.
