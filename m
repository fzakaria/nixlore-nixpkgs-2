From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: init at 0.2.0
Date: Fri, 28 Jul 2023 13:48:21 +0000
Message-ID: <219005.rc1277568023@nixpkgs.nixlore.dev>
In-Reply-To: <219005.patch.00bb7e7c4d4b@nixpkgs.nixlore.dev>
References: <219005@nixpkgs.nixlore.dev> <219005.patch.00bb7e7c4d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219005#discussion_r1277568023
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/darwin.nix b/pkgs/applications/audio/feishin/darwin.nix
> @@ -0,0 +1,40 @@
> +{ stdenv
> +, meta

`meta` is not referenced in the code of this file.
Is this expected somehow?
