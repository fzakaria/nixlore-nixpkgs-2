From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 13:17:33 +0000
Message-ID: <222229.c1477822792@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#issuecomment-1477822792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And would be nice to include the info in commit message for posterity (issue trackers come and go and this is a thing that people will investigate with `git blame` in the future).

```
https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.14.0...2.14.2

`sub-pixel` has been enabled by default since 2.14.1: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/2b6afa02ab2b7dd3796a48cf47896c4c6de4d6ba
`antialias` since 2.14.1: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/0825a178e82c58ae97e908d49e5ad7abe88ed7f5
`lcdfilter` since 2.13.95: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/e1c7c6d7442ace9c20c424265880ff57c23881f8
`hintstyle` since 2.12.1: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/98434b3392172233094cac25ade7225c93da9f1c
```
