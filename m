From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `home-manager` NixOS module's `sharedModules` stopped supplying `pkgs` argument
Date: Mon, 11 Oct 2021 01:41:46 +0000
Message-ID: <140879.c939608598@nixpkgs.nixlore.dev>
In-Reply-To: <140879@nixpkgs.nixlore.dev>
References: <140879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140879#issuecomment-939608598
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue, and bisecting it led me to the exact same commit.
