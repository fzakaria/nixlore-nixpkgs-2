From: "soareschen" <soareschen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: use libintl on darwin
Date: Tue, 02 Jun 2020 09:17:11 +0000
Message-ID: <89298.c637409245@nixpkgs.nixlore.dev>
In-Reply-To: <89298@nixpkgs.nixlore.dev>
References: <89298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89298#issuecomment-637409245
X-GitHub-Login: soareschen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "libintlOrEmpty" seemed to be phased out in 2018, according to its entry in pkgs/top-level/aliases.nix.

Got it. I have updated it to use `libintl` following the pattern in #37012.
