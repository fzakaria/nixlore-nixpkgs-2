From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: remove deprecated libevent
Date: Fri, 13 Oct 2023 10:24:13 +0000
Message-ID: <256738.rc1358079235@nixpkgs.nixlore.dev>
In-Reply-To: <256738.patch.ccb0f8712921@nixpkgs.nixlore.dev>
References: <256738@nixpkgs.nixlore.dev> <256738.patch.ccb0f8712921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256738#discussion_r1358079235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -2,7 +2,7 @@
>  , icu
>  , lua
>  , nixosTests
> -, withLibevent ? true
> +, withLibevent ? false

I think we can even go as far and just drop that option entirely
