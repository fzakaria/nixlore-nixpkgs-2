From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-telegram: doc update and cleanup
Date: Sun, 20 Nov 2022 20:19:01 +0000
Message-ID: <201560.r1187316346@nixpkgs.nixlore.dev>
In-Reply-To: <201560@nixpkgs.nixlore.dev>
References: <201560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201560#pullrequestreview-1187316346
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The code changes only revert the nix-specific substitution method, so this will be fine. Everything else relies on (new) upstream features, so there is not much that can break. I currently don't have time to test the code.

The upstream documentation does not seem to have anything about `json::` substitutions, but the author of the bridge [describes the format here](https://github.com/mautrix/telegram/issues/584#issuecomment-1250027272) (also linked in the commit messages).

Assuming that @pacien likely tested this modification, I think it is ready to merge.

Reviewed-by: CRTified <CRTified@users.noreply.github.com>
