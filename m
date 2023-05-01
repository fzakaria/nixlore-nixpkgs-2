From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Mon, 01 May 2023 13:53:45 +0000
Message-ID: <209525.c1529733142@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1529733142
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you edit pkgs/misc/lilypond/default.nix in place, you can do like this from the nixpkgs project root:

```bash
nix shell .#lilypond
```
