From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.50.1->2.0.0
Date: Sun, 29 Oct 2023 06:07:43 +0000
Message-ID: <249574.c1784008869@nixpkgs.nixlore.dev>
In-Reply-To: <249574@nixpkgs.nixlore.dev>
References: <249574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249574#issuecomment-1784008869
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philipwilk is the new update working for you? Looks like it is failing for me because of `xkbcommon`:

```console
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```
