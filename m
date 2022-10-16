From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable unit tests
Date: Sun, 16 Oct 2022 19:42:21 +0000
Message-ID: <192962.r1143331274@nixpkgs.nixlore.dev>
In-Reply-To: <192962@nixpkgs.nixlore.dev>
References: <192962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192962#pullrequestreview-1143331274
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

<s>LGTM</s> Oh, some fails on aarch64 native :/. I tried cross and that all LGTM, but no surprises since this shouldn't change much for cross. Native x86_64-linux also ok.

Possibly some tests should be disabled for some platforms and then it should be ok. At least then we can monitor that no _extra_ tests are failing and work towards enabling the remainder.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
