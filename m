From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/gnome: Port to Markdown
Date: Sat, 05 Dec 2020 05:54:25 +0000
Message-ID: <105284.c739131642@nixpkgs.nixlore.dev>
In-Reply-To: <105284@nixpkgs.nixlore.dev>
References: <105284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105284#issuecomment-739131642
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the manual with this PR's changeset and it failed to apply all the patches:

```
builder for '/nix/store/h37h3kssv82np8h3r6a174awg0zb9s12-pandoc-2.11.2.drv' failed with exit code 1; last 10 log lines:
  applying patch /nix/store/mfxkx77s89zfyd9rhlggkqdmalzxjjc7-e516f89eead99054531d96832efa50e40cba48e5.patch
  patching file src/Text/Pandoc/Writers/Docbook.hs
  applying patch /nix/store/z71nh146w4yxzx5hdw8v5zaiqa6imwc1-340f7a6e538451f39bfa80116f3b907e018253e0.patch
  patching file src/Text/Pandoc/Writers/Docbook.hs
  applying patch /nix/store/hpjfc6jjm9v8hhhr6nhq0mprxkmqpidl-1ce1e61755bb6ebe57bebe8dadfa0448a2f31a63.patch
  patching file src/Text/Pandoc/Writers/Docbook.hs
  Hunk #1 succeeded at 44 with fuzz 2 (offset 4 lines).
  Hunk #2 succeeded at 95 (offset 4 lines).
  Hunk #3 FAILED at 177.
  1 out of 3 hunks FAILED -- saving rejects to file src/Text/Pandoc/Writers/Docbook.hs.rej
```
