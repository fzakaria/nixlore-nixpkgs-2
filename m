From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Sat, 22 Apr 2023 15:45:12 +0000
Message-ID: <223271.c1518689615@nixpkgs.nixlore.dev>
In-Reply-To: <223271@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#issuecomment-1518689615
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Things have changed a lot due to the reworked packaging, would you like to take another look and see if the qt tools are now able to be located without patching?

>/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash: line 1: /nix/store/gv50hjc8an8vv95h4bd4w3dymbw1nn4a-qtbase-6.5.0/libexec/qtattributionsscanner: No such file or directory
/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash: line 1: /nix/store/gv50hjc8an8vv95h4bd4w3dymbw1nn4a-qtbase-6.5.0/libexec/qtattributionsscanner: No such file or directory

Still need patch to find the correct file path
