From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 13.2.0
Date: Tue, 01 Mar 2022 03:20:48 +0000
Message-ID: <162233.c1054958521@nixpkgs.nixlore.dev>
In-Reply-To: <162233@nixpkgs.nixlore.dev>
References: <162233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162233#issuecomment-1054958521
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When closing the PR the bot will open another PR with the same update, so I marked this as draft.


> https://github.com/NixOS/nixpkgs/pull/161893#issuecomment-1053332930: Please disable automatic updates for this package.

To disable r-ryantm updates for this package, you may add the following comment to the file ([as mentioned here](https://github.com/ryantm/nixpkgs-update/blob/6d46b9ee1476589f418bf1fc07a2a28edbe35122/src/Skiplist.hs#L131)):

```
# nixpkgs-update: no auto update
```

Or add this package to the skiplist: https://github.com/ryantm/nixpkgs-update/blob/main/src/Skiplist.hs
