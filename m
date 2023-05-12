From: "manassingh2611" <manassingh2611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.15.99 freezes at i915 module loading, breaks boot
Date: Fri, 12 May 2023 09:01:44 +0000
Message-ID: <220914.c1545417082@nixpkgs.nixlore.dev>
In-Reply-To: <220914@nixpkgs.nixlore.dev>
References: <220914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220914#issuecomment-1545417082
X-GitHub-Login: manassingh2611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary fix can be adding "nomodeset i915.modeset=1" in grub params
