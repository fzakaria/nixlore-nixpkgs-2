From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Fri, 07 May 2021 10:05:58 +0000
Message-ID: <121992.c834234327@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-834234327
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a new version based on this idea that seems to work as well. I didn't know how to append to the `preInstall` hook, so I just replaced it.
