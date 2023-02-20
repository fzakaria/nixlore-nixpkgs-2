From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Mon, 20 Feb 2023 12:26:13 +0000
Message-ID: <216673.c1436926552@nixpkgs.nixlore.dev>
In-Reply-To: <216673@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#issuecomment-1436926552
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I have jack running, I get the same error.
Oddly enough, it does work with pipewire-jack.
Also strange: for that to work, it doesn't need libjack2 in the dependencies.

I did try building with jack in the deps, but got the same result.

Any ideas on how to troubleshoot further?
I tried doing a debug build, but it failed with: ``SUMMARY: AddressSanitizer: 9289095 byte(s) leaked in 5011 allocation(s).``
