From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.8.7 -> 0.8.8
Date: Sat, 27 Mar 2021 17:32:00 +0000
Message-ID: <117634.r622688266@nixpkgs.nixlore.dev>
In-Reply-To: <117634@nixpkgs.nixlore.dev>
References: <117634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117634#pullrequestreview-622688266
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117634#issuecomment-808765569)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117634]$ ./results/oil/bin/oil
oil$ help
 help 

help oil             # list Oil language help topics
help osh             # list OSH language help topics

help TOPIC           # show help on a given topic

help osh-usage       # same as osh --help
help oil-usage       # same as oil --help

View on the web:
https://www.oilshell.org/release/$VERSION/doc/

oil$ help oil
 Overview 

  [Usage]         bundle-usage   oil-usage
  [Oil Lexing]    docstring ###    X single-command ...
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
