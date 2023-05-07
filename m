From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Simpler pure nixpkgs
Date: Sun, 07 May 2023 10:20:32 +0000
Message-ID: <223545.c1537379194@nixpkgs.nixlore.dev>
In-Reply-To: <223545@nixpkgs.nixlore.dev>
References: <223545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223545#issuecomment-1537379194
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am not mistaken, that was @Ericson2314's idea; he did a ton of work on the cross-compilation and his idea was that we would move to more advanced system declarations and deprecate the old `system` attribute. The problem is that most people don't use cross-compilation so all of this is just making their usage more complicated. Ideally, we can find a middle ground that works well for both cases.
