From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing: enable powerpc64le
Date: Mon, 25 Apr 2022 05:46:55 +0000
Message-ID: <170191.c1108102641@nixpkgs.nixlore.dev>
In-Reply-To: <170191@nixpkgs.nixlore.dev>
References: <170191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170191#issuecomment-1108102641
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bummer that this causes so much rebuild.

If you prefer I can make the patch conditional on the `hostPlatform` and submit a patch to staging that removes the conditional.  Or I could just send the patch to staging (when it reopens).  This is not even remotely release-critical.
