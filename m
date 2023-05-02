From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodejs: explicitly disable __contentAddressed"
Date: Tue, 02 May 2023 20:22:04 +0000
Message-ID: <229538.c1532098476@nixpkgs.nixlore.dev>
In-Reply-To: <229538@nixpkgs.nixlore.dev>
References: <229538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229538#issuecomment-1532098476
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can reproduce this issue with this command:

```
grep "__contentAddressed" $(nix-shell -p nix_2_3 --run "nix-instantiate -A nodejs")
```
