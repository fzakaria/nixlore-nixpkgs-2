From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 10:35:56 +0000
Message-ID: <209100.c1373452560@nixpkgs.nixlore.dev>
In-Reply-To: <209100@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#issuecomment-1373452560
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion replacing "abandoned" software with a binary blob is not an improvement.

This is just for bootstrapping purposes though. It will generate a new compiled version build from our own toolchain. It is similar with what we already do with OpenJDK and a few other things (almost sure that even our `stdenv` is bootstrapped from a binary blob, but I am not 100% sure).
