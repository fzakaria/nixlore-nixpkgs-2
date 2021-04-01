From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Thu, 01 Apr 2021 15:46:15 +0000
Message-ID: <117219.c811998187@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#issuecomment-811998187
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> having black be strict about formatting means the tests are more uniformly formatted and pleasant to work with

Given _how_ it is applied, it just makes test too annoying to write. It is applied to post-string-interpolation code, and enforces correct line breaks of _generated_ code — that's worse than nothing
