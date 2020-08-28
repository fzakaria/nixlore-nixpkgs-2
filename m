From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildGoPackage: remove references in $out/libexec"
Date: Fri, 28 Aug 2020 11:35:03 +0000
Message-ID: <96534.c682476664@nixpkgs.nixlore.dev>
In-Reply-To: <96534@nixpkgs.nixlore.dev>
References: <96534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96534#issuecomment-682476664
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not remove the `preFixup` in docker instead or change it to only remove `stdenv.cc.cc` and `glibc.dev`.
