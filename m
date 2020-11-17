From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken srcs
Date: Tue, 17 Nov 2020 14:07:01 +0000
Message-ID: <104048.c728950925@nixpkgs.nixlore.dev>
In-Reply-To: <104048@nixpkgs.nixlore.dev>
References: <104048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104048#issuecomment-728950925
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing #104045 I found a few:
```Nix
with import <nixpkgs> { }; [
  aacgain.src
  hybridreverb2.src
  m32edit.src
  x32edit.src
]

```
@robbinch
@magnetophon
