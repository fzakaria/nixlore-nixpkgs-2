From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedv: extend platform support
Date: Tue, 08 Mar 2022 17:05:37 +0000
Message-ID: <160153.c1062003151@nixpkgs.nixlore.dev>
In-Reply-To: <160153@nixpkgs.nixlore.dev>
References: <160153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160153#issuecomment-1062003151
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good, but `lpcnetfreedv` seems to fail on `aarch64-darwin`:
```
configure: error: unrecognized options: --enable-universal-binaries
```
