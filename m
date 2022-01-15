From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: 2.0.1 -> 3.0.0
Date: Sat, 15 Jan 2022 01:05:48 +0000
Message-ID: <155059.c1013568248@nixpkgs.nixlore.dev>
In-Reply-To: <155059@nixpkgs.nixlore.dev>
References: <155059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155059#issuecomment-1013568248
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, compiling from the top-level (with `nixpkgs-review`, for instance) fails, due to `libudev` not being passed as an argument. I will attempt to solve this issue.

EDIT: I realized that `libudev` is merely an alias to `udev` and altered the argument accordingly. The issue is now solved.
