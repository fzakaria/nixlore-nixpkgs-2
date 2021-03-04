From: "alexanderwatanabe" <alexanderwatanabe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Thu, 04 Mar 2021 03:03:46 +0000
Message-ID: <94032.c790251140@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-790251140
X-GitHub-Login: alexanderwatanabe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the bash script they use to turn the blackmagic download into a .deb, it looks like since ver15 the file has been a self-extracting archive? Only version 15 uses "xorriso" to extract the package?

edit: sorry I think I confused the installer for the file you download from blackmagic. leaving this up in case that's not the case >_<
