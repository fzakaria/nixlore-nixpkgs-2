From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.6-> 1.1.8 & Add darwin support
Date: Wed, 23 Dec 2020 15:01:06 +0000
Message-ID: <107443.rc548000086@nixpkgs.nixlore.dev>
In-Reply-To: <107443.rc547690561@nixpkgs.nixlore.dev>
References: <107443@nixpkgs.nixlore.dev> <107443.rc547690561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107443#discussion_r548000086
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/darwin.patch b/pkgs/development/libraries/zchunk/darwin.patch
> @@ -0,0 +1,26 @@
> +diff --git a/meson.build b/meson.build

I don't think that's a blocker, but I think that would be smart.
Otherwise we'll just have to adapt the patch for future updates when it would be easier to just have it done upstream.
