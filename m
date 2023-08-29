From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Tue, 29 Aug 2023 07:37:55 +0000
Message-ID: <241992.rc1308350998@nixpkgs.nixlore.dev>
In-Reply-To: <241992.rc1285122019@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev> <241992.rc1285122019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#discussion_r1308350998
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    inherit version pname src;
> +    extraPkgs = pkgs: with pkgs; [libsecret ];
> +  };
> +  appimageContents = appimageTools.extractType2 {
> +    inherit version pname src;
> +  };
> +in
> +mkDerivation rec {

Please ignore this comment, this cannot be applied here.
