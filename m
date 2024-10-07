From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Mon, 07 Oct 2024 23:18:08 +0000
Message-ID: <236850.c2398121923@nixpkgs.nixlore.dev>
In-Reply-To: <236850@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#issuecomment-2398121923
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please don't resurrect old prs like this and this isn't really relevant to nix at all.

still, the way to use this is to set `credential.helper` in your git config to the path to the gcm binary. if using home-manager, this would be done for example by setting `programs.git.extraConfig.credential.helper = "${pkgs.git-credential-manager}/bin/git-credential-manger";`.
