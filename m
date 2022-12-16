From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia_18: use more bundle libraries to avoid failing version checks
Date: Fri, 16 Dec 2022 07:26:59 +0000
Message-ID: <206327.r1220389772@nixpkgs.nixlore.dev>
In-Reply-To: <206327@nixpkgs.nixlore.dev>
References: <206327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206327#pullrequestreview-1220389772
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Standard blurb around bundled libraries: those tend to accumulate bugs already fixed in more frequently used derivation, sometimes cause issues when both bundled and standalone libraries get loaded into address space together and stomp of one another's symbols.

Reviewed-by: trofi <trofi@users.noreply.github.com>
