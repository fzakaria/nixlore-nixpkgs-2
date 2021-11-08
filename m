From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: mark broken on darwin < 10.13
Date: Mon, 08 Nov 2021 01:32:14 +0000
Message-ID: <145026.c962737732@nixpkgs.nixlore.dev>
In-Reply-To: <145026@nixpkgs.nixlore.dev>
References: <145026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145026#issuecomment-962737732
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. Our x86_64-darwin stdenv uses a 10.12 deployment target so that build would've failed anyway.
