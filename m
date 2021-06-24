From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: add qtwayland for Wayland support
Date: Thu, 24 Jun 2021 02:57:20 +0000
Message-ID: <127959.c867295691@nixpkgs.nixlore.dev>
In-Reply-To: <127959@nixpkgs.nixlore.dev>
References: <127959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127959#issuecomment-867295691
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I had accidentally unset the XDG_SESSION_TYPE environment variable in the same shell I was testing, while that does tweak fix the issue, sadly this patch does not.
