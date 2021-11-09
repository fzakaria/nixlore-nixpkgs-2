From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Tue, 09 Nov 2021 15:51:39 +0000
Message-ID: <145071.c964281188@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#issuecomment-964281188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it would be needed to be set unconditionally, for it to not fail at runtime on Linux. Unfortunately we don't have a package to test that against.

This is why I think it is better to simply remove it. We can't even make sure that this library is working properly because there is no other package that depends on it in nixpkgs.
