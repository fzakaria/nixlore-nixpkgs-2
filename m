From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Sun, 02 May 2021 09:15:29 +0000
Message-ID: <121293.c830777247@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830777247
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/virtualisation/fetch-instance-ssh-keys.bash` uses `umask 077` early on, so it should be fine.
