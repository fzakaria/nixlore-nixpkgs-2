From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [20.09] Switch latest kernel to 5.10
Date: Sat, 09 Jan 2021 10:59:37 +0000
Message-ID: <108609.c757132269@nixpkgs.nixlore.dev>
In-Reply-To: <108609@nixpkgs.nixlore.dev>
References: <108609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108609#issuecomment-757132269
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
chmod: missing operand after 'u-w'
Try 'chmod --help' for more information.
```
Maybe you didn't backport the fix from 3088dcb148e8110aa6102e8c3a2c7ee5af1348f1 correctly?
