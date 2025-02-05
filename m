From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace gnome-keyring ssh-agent by gcr
Date: Wed, 05 Feb 2025 21:58:23 +0000
Message-ID: <140824.c2638112442@nixpkgs.nixlore.dev>
In-Reply-To: <140824@nixpkgs.nixlore.dev>
References: <140824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140824#issuecomment-2638112442
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently taking a look at this. The thing I'm mostly wondering about is, do we need a whole new module for this? Can we not make this an option in the `gnome-keyring` or `ssh` module?

I managed to make `gcr_4` build with `ssh_agent`, however this somehow removes the `gcr-viewer-gtk4` binary. No clue if that's breaking or not, but it does seem like a weird choice at first for it to be the only output of `gcr_4` so I assume probably not.

EDIT: Given that this is not completely ready yet, this definitely could be an option in `gnome-keyring` itself. Just not sure how everything would look like.
