From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove trailing whitespace
Date: Fri, 01 Jan 2021 13:50:51 +0000
Message-ID: <108118.c753319085@nixpkgs.nixlore.dev>
In-Reply-To: <108118@nixpkgs.nixlore.dev>
References: <108118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108118#issuecomment-753319085
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix-shell -p editorconfig-checker --run 'editorconfig-checker -disable-indent-size -disable-indent-size -disable-insert-final-newline -disable-indentation' | decolorize | grep -v '^[[:blank:]]' | cut -d':' -f1 | xargs sed -i '' -E "s/[[:space:]]*$//"
```
