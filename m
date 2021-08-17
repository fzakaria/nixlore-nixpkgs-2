From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcrypt.so.1: support newer hash types via libxcrypt
Date: Tue, 17 Aug 2021 14:31:39 +0000
Message-ID: <112371.c900350694@nixpkgs.nixlore.dev>
In-Reply-To: <112371@nixpkgs.nixlore.dev>
References: <112371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112371#issuecomment-900350694
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ppp expects and checks libcrypt in glibc

ppp does not depend on libcrypt from glibc anymore since 2.4.8 (https://github.com/ppp-project/ppp/commit/3c7b86229f7bd2600d74db14b1fe5b3896be3875), so that should not be a blocker anymore.
