From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Sat, 29 May 2021 09:29:15 +0000
Message-ID: <124783.c850803410@nixpkgs.nixlore.dev>
In-Reply-To: <124783@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#issuecomment-850803410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @delroth @vdot0x23 @baroncharlus 

I rewrote the Stubby module to not take any default configuration but to document that the default configuration can be borrowed directly from the release with `stubby.passthru.exampleSettings`.
