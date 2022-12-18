From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Sun, 18 Dec 2022 06:44:53 +0000
Message-ID: <206421.c1356698865@nixpkgs.nixlore.dev>
In-Reply-To: <206421@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#issuecomment-1356698865
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~For MIOpen, if the KDBs are fetched with fetchurl, and are not technically an output of MIOpen, will hydra still fail it?
I think I can just ``ln -s`` them into the output.~~
~~If we did that, would those KDBs be cached with hydra as something to download? Each one is \~250-600MB.~~
Checked in the matrix chat, looks like this is a-ok.
