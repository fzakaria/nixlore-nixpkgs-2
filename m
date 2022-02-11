From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `spice-gtk` fails because it cannot find Python's `pyparsing`
Date: Fri, 11 Feb 2022 18:02:04 +0000
Message-ID: <159270.c1036471865@nixpkgs.nixlore.dev>
In-Reply-To: <159270@nixpkgs.nixlore.dev>
References: <159270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159270#issuecomment-1036471865
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...and now I see that this is fixed by #156305 . I did my search before, but I haven't seen that one.

This PR is already on nixos-unstable, but I still cannot compile `spice-gtk`:

```
subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found
```
