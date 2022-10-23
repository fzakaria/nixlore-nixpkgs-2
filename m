From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli2: 2.7.33 -> 2.8.5
Date: Sun, 23 Oct 2022 21:07:17 +0000
Message-ID: <197270.c1288201491@nixpkgs.nixlore.dev>
In-Reply-To: <197270@nixpkgs.nixlore.dev>
References: <197270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197270#issuecomment-1288201491
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing the work on this. I'm a little concerned with how slow tests are - I made the mistake of trying to build on my laptop the first time, and only moving to a 32 thread Ryzen made this a semi-tolerable experience (at "just" ~10 minutes). I suppose as long as there's a cached build this is fine, but after 20 minutes I was (according to the output) 1% done on my 8 thread intel laptop.
