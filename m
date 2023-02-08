From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Wed, 08 Feb 2023 14:50:09 +0000
Message-ID: <207047.c1422716312@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1422716312
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My [trivial attempt at version 4](https://github.com/NixOS/nixpkgs/compare/master...vcunat:nixpkgs:p/transmission-4) fails with `error: 'dht_callback_t' has not been declared`.

`dht` also needed an update. See https://github.com/NixOS/nixpkgs/pull/215316 for that.
