From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Mon, 02 Oct 2023 12:07:00 +0000
Message-ID: <258489.c1742895698@nixpkgs.nixlore.dev>
In-Reply-To: <258489@nixpkgs.nixlore.dev>
References: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489#issuecomment-1742895698
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build `mongodb-4_4` on master. The memory size of the machine is 32G, though.

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A mongodb-4_4
/nix/store/9jyxv99zwzqjbx4xlhw1gyvpn3qz2p97-mongodb-4.4.23
```
