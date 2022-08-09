From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: remove link with build libcxxabi
Date: Tue, 09 Aug 2022 17:32:50 +0000
Message-ID: <185766.c1209667531@nixpkgs.nixlore.dev>
In-Reply-To: <185766@nixpkgs.nixlore.dev>
References: <185766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185766#issuecomment-1209667531
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the loop was apparently a mistake, because sometimes it's more than one dylib? Looks like just another copy of the same. Any way, I restored the loop.

I did a successful stdenv rebuild on aarch64-darwin and confirmed my problem went away in the build I was trying.
