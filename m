From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: init at 1.5.0
Date: Mon, 13 Jun 2022 10:06:30 +0000
Message-ID: <161942.c1153726216@nixpkgs.nixlore.dev>
In-Reply-To: <161942@nixpkgs.nixlore.dev>
References: <161942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161942#issuecomment-1153726216
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running mongosh is broken on master:
```
$ nix run github:NixOS/nixpkgs/master#mongosh
MongoshWarning: [CLIREPL-10001] Mismatched node version. Required version: >=16.15.0. Currently using: v14.19.3. Exiting...
```
mongosh now [requires nodejs 16.x since 1.5.0](https://github.com/mongodb-js/mongosh/releases/tag/v1.5.0)
