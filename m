From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Tue, 02 Jun 2020 13:08:45 +0000
Message-ID: <89270.r422657320@nixpkgs.nixlore.dev>
In-Reply-To: <89270@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#pullrequestreview-422657320
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.
With ``nix-review pr 89270``, **doesn't build**. Seems to be b/c of upstream test failures. However, this is a strict improvement and it would likely build if tests disabled. See comments in thread for status of Julia testing in Nix @twhitehead.
Fixes fallout from #83888

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
