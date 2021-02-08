From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Mon, 08 Feb 2021 11:42:42 +0000
Message-ID: <112147.c775085655@nixpkgs.nixlore.dev>
In-Reply-To: <112147@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#issuecomment-775085655
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 

The sha256 -> hash thing as a script:

```
find -iname "*.nix" -type f -exec sed 's|sha256 = "sha256|hash = "sha256|g' -i {} +
```

Other packages could benefit from this fix aswell, should I make a PR to run this over the whole tree?
