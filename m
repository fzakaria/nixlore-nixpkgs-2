From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220825.0828.c10f01f -> 20221031.1308.130cc26
Date: Thu, 17 Nov 2022 21:50:17 +0000
Message-ID: <199821.rc1025768276@nixpkgs.nixlore.dev>
In-Reply-To: <199821.patch.6b237a4a0688@nixpkgs.nixlore.dev>
References: <199821@nixpkgs.nixlore.dev> <199821.patch.6b237a4a0688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199821#discussion_r1025768276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client.nix b/pkgs/applications/networking/instant-messengers/jami/client.nix
> @@ -21,17 +21,17 @@
>  , qtsvg
>  , qtwebengine
>  , qtwebchannel
> -, withWebengine ? true
> +# https://git.jami.net/savoirfairelinux/jami-client-qt/-/issues/881
> +# , withWebengine ? false

https://git.jami.net/savoirfairelinux/jami-client-qt/-/commit/9b2dbb64eaa9256f800dfa69d897545f4b0affd2
