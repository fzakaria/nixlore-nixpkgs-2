From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia drivers fail to install
Date: Sun, 18 Dec 2022 09:15:28 +0000
Message-ID: <205125.c1356745880@nixpkgs.nixlore.dev>
In-Reply-To: <205125@nixpkgs.nixlore.dev>
References: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125#issuecomment-1356745880
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A followup to this issue, `/proc/cmdline` is actually available is the sandbox, introducing some impurity into the sandbox (which I would consider as a nix bug)
