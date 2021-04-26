From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Mon, 26 Apr 2021 22:58:23 +0000
Message-ID: <117081.c827193689@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827193689
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I found an error in file-roller.
Steps to reproduce:
1. Download the zip file of gnome-40 branch from github: https://github.com/NixOS/nixpkgs/archive/refs/heads/gnome-40.zip
2. Open the archive with Archive Manager (file-roller)
3. Notice the failure to unzip: `An error occured while extracting files Fatal error`
Workaround: Right click on the archive and then extract.
