From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Wed, 26 May 2021 17:12:17 +0000
Message-ID: <122998.c848955472@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-848955472
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the same revision of nixpkgs but got a different derivation:
```
nix-instantiate -A neovide
/nix/store/4s7wmp7hmmd0i7qjw56zbvbg0l1jgdna-neovide-20210515.drv
```
I could successfully build this derivation.
