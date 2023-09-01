From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs generic: add `libXi` in `buildInputs` when `withXinput2`
Date: Fri, 01 Sep 2023 09:47:17 +0000
Message-ID: <252721.r1606631065@nixpkgs.nixlore.dev>
In-Reply-To: <252721@nixpkgs.nixlore.dev>
References: <252721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252721#pullrequestreview-1606631065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reword the commit:

```
emacs: add missing `libXì  dependency when enabling `withXinput2`


Without libXi, the configure flag `--with-xinput2` has no effect.

This can be verified by looking up the variable `system-configuration-features` in Emacs.
```
