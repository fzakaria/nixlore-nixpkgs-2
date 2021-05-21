From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znc: fixed chown not working after hardening
Date: Fri, 21 May 2021 10:47:28 +0000
Message-ID: <123883.c845862578@nixpkgs.nixlore.dev>
In-Reply-To: <123883@nixpkgs.nixlore.dev>
References: <123883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123883#issuecomment-845862578
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@chown` is included in `@system-service`, but `~@privileged` removes it again.
