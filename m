From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix pkgsMusl
Date: Thu, 06 Apr 2023 09:18:21 +0000
Message-ID: <224947.c1498747396@nixpkgs.nixlore.dev>
In-Reply-To: <224947@nixpkgs.nixlore.dev>
References: <224947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224947#issuecomment-1498747396
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way we could get this to not cause any rebuilds for non-musl, so we can get it into staging-next?  If we just merge this into staging now, we'll have a cycle where musl is completely broken.  (We can then immediately remove any musl conditional we don't want to keep on staging, to keep the code clean.)
