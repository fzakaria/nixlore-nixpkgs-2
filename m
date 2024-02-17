From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE System Color Corrections doesn't load libraries
Date: Sat, 17 Feb 2024 16:42:47 +0000
Message-ID: <105806.c1950252777@nixpkgs.nixlore.dev>
In-Reply-To: <105806@nixpkgs.nixlore.dev>
References: <105806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105806#issuecomment-1950252777
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved the previous copy error after stracing the import program `colord-kde-icc-importer`, running `mkdir ~/.local/share/icc` was enough to fix the copy file error.

EDIT: Yet, I still cannot see the profile, I imported into the GUI, this still is bugged, I guess, the bug might be upstream, I'm not sure where it lies.
