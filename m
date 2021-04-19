From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wrapper: unset GDK_BACKEND with forceWayland
Date: Mon, 19 Apr 2021 12:42:10 +0000
Message-ID: <119804.c822435923@nixpkgs.nixlore.dev>
In-Reply-To: <119804@nixpkgs.nixlore.dev>
References: <119804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119804#issuecomment-822435923
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens IMO, `forceWayland` is already a hack/workaround for this usecase. I think this patch is in scope for it.
I'm pretty sure I'm not setting GDK_BACKEND=x11 (I checked the slack wrapper), but slack's /proc/environ is empty, so I can't tell where exactly it appears.
