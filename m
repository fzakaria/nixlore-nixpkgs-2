From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.x86_64-darwin fails on staging-next
Date: Mon, 08 Feb 2021 21:09:36 +0000
Message-ID: <112417.c775463543@nixpkgs.nixlore.dev>
In-Reply-To: <112417@nixpkgs.nixlore.dev>
References: <112417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112417#issuecomment-775463543
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bisects to 2dcc858efc723e3865629ba140b28c5365069ed1 #94642. ~~Reverting 6e3f4c90790f112f6b6da54b9f1eb0e85310ee64 seems to fix the issue.~~

cc @Mic92
