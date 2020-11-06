From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: patch updates
Date: Fri, 06 Nov 2020 01:01:17 +0000
Message-ID: <101636.c722737590@nixpkgs.nixlore.dev>
In-Reply-To: <101636@nixpkgs.nixlore.dev>
References: <101636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101636#issuecomment-722737590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh I rebased this on top of the latest to bringing your fixes for builds affected by the pip reproducibility patch.

Unfortunately, I'm still affected by https://github.com/xianyi/OpenBLAS/issues/2970 and unable to build numpy (without disabling tests). So, I'll need to wait for hydra to build it for me to progress much further

EDIT:

actually, I'll just disable numpy tests locally and continue on with stabilizing
