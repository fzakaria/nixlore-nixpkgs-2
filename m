From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add libpulseaudio to LD_LIBRARY_PATH
Date: Thu, 12 Jan 2023 14:54:43 +0000
Message-ID: <205790.rc1068223051@nixpkgs.nixlore.dev>
In-Reply-To: <205790.rc1052489816@nixpkgs.nixlore.dev>
References: <205790@nixpkgs.nixlore.dev> <205790.rc1052489816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205790#discussion_r1068223051
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -9,6 +9,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , electron
> +, libpulseaudio

@muscaln Gentle ping on this PR if you have time :)

If you don't have time I'm happy to make a new PR to supersede this one too, so meetings can get fixed for folks
