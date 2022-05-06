From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.pleroma: fix test, remove toot patch
Date: Fri, 06 May 2022 15:32:06 +0000
Message-ID: <171825.c1119744497@nixpkgs.nixlore.dev>
In-Reply-To: <171825@nixpkgs.nixlore.dev>
References: <171825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171825#issuecomment-1119744497
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to fix the cookie thing for the test as well :/

```
pleroma # ++ pleroma_ctl user new jamy jamy@nixos.test --password jamy-password --moderator --admin -y
pleroma # cat: /nix/store/i6257hhqz04kxhr09m7wccgag50gyg7n-pleroma-2.4.3/releases/COOKIE: No such file or directory
```

Edit: fixing it, don't merge.
