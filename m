From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentracker: add overridable build flags
Date: Sun, 21 Jan 2024 16:56:10 +0000
Message-ID: <156795.r1835379003@nixpkgs.nixlore.dev>
In-Reply-To: <156795@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795#pullrequestreview-1835379003
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see I overlooked this PR for quite a while. I've updated it on my branch: https://github.com/bobvanderlinden/nixpkgs/tree/opentracker

The build flags seem to be working fine when building locally. ipv6 support is there if enabled and isn't when disabled.

The updateScript works as well. Still good to note that `opentracker` itself hasn't been updated since 2021, so I doubt there will be many new versions. It cannot hurt to have a updateScript regardless.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
