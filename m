From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebkit: 5.212-alpha-01-26-2018 -> 5.212.0-alpha4
Date: Thu, 06 Aug 2020 23:33:34 +0000
Message-ID: <94825.c670241658@nixpkgs.nixlore.dev>
In-Reply-To: <94825@nixpkgs.nixlore.dev>
References: <94825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94825#issuecomment-670241658
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to `${version}` inside `rev` being `stdenv.lib.version`.

After removing the global `with stdenv.lib;`, I could get it to compile (and some application using it to run)
