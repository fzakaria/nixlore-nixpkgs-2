From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: use system certificates to fix letsencrypt
Date: Wed, 27 Oct 2021 20:38:58 +0000
Message-ID: <143125.rc737828421@nixpkgs.nixlore.dev>
In-Reply-To: <143125.patch.bf0c0cc767e6@nixpkgs.nixlore.dev>
References: <143125@nixpkgs.nixlore.dev> <143125.patch.bf0c0cc767e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143125#discussion_r737828421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -10,6 +10,7 @@
>  , gnutls ? null
>  , libgcrypt ? null

```suggestion
, gnutls
, libgcrypt
```

packages should never default to null if not defined because it only creates and hides bugs.
