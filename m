From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.2 -> 253.3
Date: Tue, 11 Apr 2023 07:17:04 +0000
Message-ID: <225040.c1502799714@nixpkgs.nixlore.dev>
In-Reply-To: <225040@nixpkgs.nixlore.dev>
References: <225040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225040#issuecomment-1502799714
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't properly run the tests, due to a regression in pyopenssl, which we seem to have in our VM test harness.

The changes however look harmless, so let's get this in.
