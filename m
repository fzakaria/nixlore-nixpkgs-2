From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice-7.5.4.1 keeps failing with unstable
Date: Sat, 29 Jul 2023 07:05:13 +0000
Message-ID: <245994.c1656580797@nixpkgs.nixlore.dev>
In-Reply-To: <245994@nixpkgs.nixlore.dev>
References: <245994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245994#issuecomment-1656580797
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if you're building the qt variant, that should've been fixed in 9e0bf8497f75cba60b5c7e9d1f84b9488ff2f4cc.
Are you sure the nixpkgs rev you tested with is newer than that?
