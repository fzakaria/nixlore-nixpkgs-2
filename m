From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Sun, 03 Jul 2022 06:35:43 +0000
Message-ID: <179961.c1173022149@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173022149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds: as for the build farm, the thing is that it already has rebuilt coreutils and very many packages depending on it; for users, basically every staging iteration has a stdenv rebuild anyway.
