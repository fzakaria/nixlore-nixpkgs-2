From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm prettier
Date: Mon, 15 Nov 2021 20:08:53 +0000
Message-ID: <126804.c969276935@nixpkgs.nixlore.dev>
In-Reply-To: <126804@nixpkgs.nixlore.dev>
References: <126804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126804#issuecomment-969276935
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's in the normal `nodePackages` but not `nodePackages_latest`

```
λ ls $(nix path-info nixpkgs#nodePackages.prettier)/bin
 prettier

λ ls $(nix path-info nixpkgs#nodePackages_latest.prettier)/bin
lsd: /nix/store/mah61fapmawvg62jxgd3z889gy9gryf3-prettier-2.4.1/bin: No such file or directory (os error 2).
λ ls $(nix path-info nixpkgs#nodePackages_latest.prettier)
 lib
```

Please open a separate issue
