From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD segfaults on nixos-unstable when spaceNav support is enabled
Date: Fri, 05 Mar 2021 06:50:51 +0000
Message-ID: <115150.c791198664@nixpkgs.nixlore.dev>
In-Reply-To: <115150@nixpkgs.nixlore.dev>
References: <115150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115150#issuecomment-791198664
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, just to make sure, I rebuilt FreeCAD with `spaceNavSupport = false;` on both latest nixos-unstable and latest (96e9a7c30b79ff633eb2c48ab42428e63997429f) git master, and it doesn't segfault on start.
