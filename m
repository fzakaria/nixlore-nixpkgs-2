From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: disable rbac tests
Date: Sun, 12 Dec 2021 04:16:50 +0000
Message-ID: <150359.c991832396@nixpkgs.nixlore.dev>
In-Reply-To: <150359@nixpkgs.nixlore.dev>
References: <150359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150359#issuecomment-991832396
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it could make sense to reduce the default `timeout` for `nixosTests`, 10 hours seems like it might be a bit wasteful.

Not sure how much hassle it might be to try and change it?
