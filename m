From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2 -> 8, overhaul tests
Date: Thu, 12 Aug 2021 22:05:08 +0000
Message-ID: <133556.c897998101@nixpkgs.nixlore.dev>
In-Reply-To: <133556@nixpkgs.nixlore.dev>
References: <133556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133556#issuecomment-897998101
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests cover failure modes pretty well now, but something it doesn't really test much is the _correct_ operation of it as a `malloc`. I wonder if I should consider adding some sort of malloc torture test. Any suggestions?
