From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove trailing whitespace
Date: Fri, 01 Jan 2021 13:01:45 +0000
Message-ID: <108118.c753313716@nixpkgs.nixlore.dev>
In-Reply-To: <108118@nixpkgs.nixlore.dev>
References: <108118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108118#issuecomment-753313716
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  find . -name "*.nix" -type f -print0 | xargs -0 sed -i '' -E "s/[[:space:]]*$//"
```
This doesn't consider the exclusions in https://github.com/NixOS/nixpkgs/blob/master/.editorconfig, lots to these files shouldn't be changed.
