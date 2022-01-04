From: "karnawhat" <karnawhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XQuartz does not display anything on screen
Date: Tue, 04 Jan 2022 21:59:28 +0000
Message-ID: <151816.c1005201263@nixpkgs.nixlore.dev>
In-Reply-To: <151816@nixpkgs.nixlore.dev>
References: <151816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151816#issuecomment-1005201263
X-GitHub-Login: karnawhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan Any pointers on what might be the issue here? The only thing I can think of is upgrading XQuartz to the latest version (2.8.1) with the following (new) compilation [instructions](https://github.com/XQuartz/XQuartz/blob/XQuartz-2.8.1/compile.sh).

Additionally, the current version of XQuartz as defined in `nixpkgs` is confusing. Rather than inherit the `xorg-server` version, we should use the official version provided by the authors.
