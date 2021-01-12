From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: 0.17.0 -> 0.18.0
Date: Tue, 12 Jan 2021 18:55:16 +0000
Message-ID: <109114.c758866059@nixpkgs.nixlore.dev>
In-Reply-To: <109114@nixpkgs.nixlore.dev>
References: <109114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109114#issuecomment-758866059
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it:
```
116f7a6daaa2d29db30bc0765427d011fa99ce9c is the first bad commit
commit 116f7a6daaa2d29db30bc0765427d011fa99ce9c
Author: Noémi Ványi <sitbackandwait@gmail.com>
Date:   Fri Oct 9 15:49:48 2020 +0200

    Force admins to set secret_key if debug mode is disabled
    
    This commit also enables debug mode for unit tests.

```
Looks like we must set `secret_key` in the test.
