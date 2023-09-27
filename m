From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Wed, 27 Sep 2023 13:57:43 +0000
Message-ID: <256884.r1646650697@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#pullrequestreview-1646650697
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great, thanks. Now the only problem is the weird Darwin hash mismatch.

@NixOS/darwin-maintainers  Could somebody with access to a Darwin system help us here, checking if case-sensitivity is relevant as guessed by @aehlig above?

@clkamp If we can't figure it out soon, we could make the build Linux-only for now and try to fix Darwin in a follow-up PR, so we can merge this here.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
