From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-autoconnect: init at unstable-2021-02-01
Date: Sat, 16 Jul 2022 03:09:28 +0000
Message-ID: <181678.rc922618391@nixpkgs.nixlore.dev>
In-Reply-To: <181678.patch.a211a787b0e2@nixpkgs.nixlore.dev>
References: <181678@nixpkgs.nixlore.dev> <181678.patch.a211a787b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181678#discussion_r922618391
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
> @@ -0,0 +1,38 @@
> +# Call with libsForQt5.callPackage

I don't think this comment is necessary. (If you disagree, do you mind explaining why? Happy to hear your opinion on this.)
