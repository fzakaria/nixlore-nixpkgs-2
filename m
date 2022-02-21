From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: init at 2.9.1
Date: Mon, 21 Feb 2022 01:51:53 +0000
Message-ID: <149751.r888133262@nixpkgs.nixlore.dev>
In-Reply-To: <149751@nixpkgs.nixlore.dev>
References: <149751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149751#pullrequestreview-888133262
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Check correct usage of
```
 ++ lib.optionals condition [ listItem1 listItem2 ]
```
vs
```
 ++ lib.optional condition singleItem;
```
