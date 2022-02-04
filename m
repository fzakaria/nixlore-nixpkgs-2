From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: can't build
Date: Fri, 04 Feb 2022 01:07:44 +0000
Message-ID: <158022.c1029546459@nixpkgs.nixlore.dev>
In-Reply-To: <158022@nixpkgs.nixlore.dev>
References: <158022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158022#issuecomment-1029546459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, looks like steam is causing the issue. Most likely because it's usting `glibc_multi`. You can just remove steam, update, add it back.
