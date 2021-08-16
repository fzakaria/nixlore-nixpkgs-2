From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] Backport 21.05 emacs pkgs updates
Date: Mon, 16 Aug 2021 19:56:48 +0000
Message-ID: <133695.c899778549@nixpkgs.nixlore.dev>
In-Reply-To: <133695@nixpkgs.nixlore.dev>
References: <133695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133695#issuecomment-899778549
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis would it help cutting it down to less files affected? one commit I mentioned before touched a lot of files, by editing that commit to leave only changes to Emacs packages it results in:

https://github.com/NixOS/nixpkgs/compare/release-21.05...afrepues:backport-21.05-emacs-pkgs-updates-v1
