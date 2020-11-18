From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 07:14:23 +0000
Message-ID: <103183.c729485234@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-729485234
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I revert the gdb change then `pkgsMusl.haskellPackages.hello` builds fine, obviously this update shouldn't be reverted but it's nice to know that this change should enable `pkgsMusl.haskellPackages.hello` to work once gdb is working again.
