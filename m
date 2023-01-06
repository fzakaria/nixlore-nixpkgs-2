From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Fri, 06 Jan 2023 16:52:12 +0000
Message-ID: <207047.c1373888175@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1373888175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My [trivial attempt at version 4](https://github.com/NixOS/nixpkgs/compare/master...vcunat:nixpkgs:p/transmission-4) fails with `error: 'dht_callback_t' has not been declared`.

So I don't know... perhaps the working variant with `openssl_legacy` for now.
