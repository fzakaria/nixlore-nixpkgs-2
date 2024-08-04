From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Sun, 04 Aug 2024 00:25:45 +0000
Message-ID: <204713.c2267214713@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#issuecomment-2267214713
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/332096, TL;DR: the systemd services installed from the upstream are completely non-functional as they hard-code a path to a script in `/usr/share` that isn't installed in the first place (and, actually, shouldn't be installed at that path on NixOS anyway). Automatic scrubbing is currently entirely non-functional on NixOS. Which is mildly to very bad, depending on how you look at it.
