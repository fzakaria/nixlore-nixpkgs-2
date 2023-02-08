From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: fix also .so names in darwin
Date: Wed, 08 Feb 2023 21:22:24 +0000
Message-ID: <202575.c1423255915@nixpkgs.nixlore.dev>
In-Reply-To: <202575@nixpkgs.nixlore.dev>
References: <202575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202575#issuecomment-1423255915
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a large rebuild and needs to target staging.

Is it not fairly common for libraries to be named something like `.so.1.2.3`? Or is there a reason it doesn't handle those?

Besides that, this seems benign. If there is some edge case this breaks, I'm not sure we're going to find it until it hits staging-next.
