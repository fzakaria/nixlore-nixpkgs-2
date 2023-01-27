From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: forward prePatch, postPatch and postBuild to vendoring
Date: Fri, 27 Jan 2023 00:33:32 +0000
Message-ID: <212800.r1271968138@nixpkgs.nixlore.dev>
In-Reply-To: <212800@nixpkgs.nixlore.dev>
References: <212800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212800#pullrequestreview-1271968138
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm still looking at improving the FOD vendor but I'm fine with this.

This will probably break a few packages but that won't be noticed until the vendor hash changes or if they are uncached.

Reviewed-by: zowoq <zowoq@users.noreply.github.com>
