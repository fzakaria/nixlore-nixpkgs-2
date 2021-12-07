From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: patch ffmpeg usage
Date: Tue, 07 Dec 2021 03:53:46 +0000
Message-ID: <149212.rc763608533@nixpkgs.nixlore.dev>
In-Reply-To: <149212.patch.ea03d4b8d958@nixpkgs.nixlore.dev>
References: <149212@nixpkgs.nixlore.dev> <149212.patch.ea03d4b8d958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149212#discussion_r763608533
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discordpy/default.nix b/pkgs/development/python-modules/discordpy/default.nix
> @@ -6,6 +6,7 @@
>  , pynacl
>  , pythonOlder
>  , withVoice ? true
> +, ffmpeg ? withVoice

the `? withVoice` doesn't mean anything
