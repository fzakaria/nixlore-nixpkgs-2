From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Wed, 10 Jun 2020 18:27:56 +0000
Message-ID: <89179.c642183026@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-642183026
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice no, not really. AFAIK @jlesquembre is still in favor of this PR while I'm more against it due to the problem explained in https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-637067362 and also the resulting inconsistent behaviour between a login via a display manager or tty. I also looked at the desktop entries on my system and most files don't use absolute paths. I don't have a strong opinion on this though and I don't use a display manager anyway.

@jlesquembre if you still want this PR to get merged it would be good if you could ping a few other maintainers familiar with desktop entries and display manager (you can e.g. check the Git history). I think `@jtojnar` might e.g. be a good fit or actually even better `@NixOS/freedesktop`. If not feel free to close this PR.
