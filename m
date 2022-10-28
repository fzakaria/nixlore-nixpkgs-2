From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhs: init at 0.1.1
Date: Fri, 28 Oct 2022 14:31:54 +0000
Message-ID: <198112.c1295074607@nixpkgs.nixlore.dev>
In-Reply-To: <198112@nixpkgs.nixlore.dev>
References: <198112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198112#issuecomment-1295074607
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is marked as a draft -- but I figured I'd mention something: according to the README, VHS depends on ffmpeg and ttyd.

I think it would be good for UX if we wrap the binary with these programs in its PATH, so things will just work when users, for example, launch a shell with `vhs`.
