From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Sat, 09 Oct 2021 02:51:21 +0000
Message-ID: <140970.c939211239@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-939211239
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it hangs, the nix-daemon stays stuck on it. Even if I cancel the build and try to build again, it is stuck at waiting for `lock on ...`. I have to restart the machine completely.
