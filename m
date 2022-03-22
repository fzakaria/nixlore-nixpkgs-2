From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Mar 2022 06:29:38 +0000
Message-ID: <160343.c1074786853@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1074786853
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jtojnar, unsure what causes cairo test failures but I did a new branch from scratch without pending RC and applying patches from this branch as needed by errors and got cairo passing and working.

Currently testing issues mentioned on the project board.

https://github.com/LibreCybernetics/nixpkgs/tree/gnome-42

EDIT:

 - Not experiencing the accesibility submenu not loading on GDM, only 1 icon issue and accesibility options are toggable.
 - Not experiencing gnome-remote-desktop test failure
