From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Fri, 10 Dec 2021 23:23:44 +0000
Message-ID: <148396.c991369654@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-991369654
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checking more into the failure, the related code was there from 2 months ago https://github.com/NixOS/nix/blame/6e684d1b8747ed0180489eacbdf920a82162e249/src/libutil/config.cc#L323
it is likely due to another update.

I've had a look at the boost update and it doesn't seem to be the cause.
There seems to be have been a libcxx update, but I can't find the related commit. on staging-next libcxx 11 is used while on master libcxx 7 is used.
