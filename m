From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: apply patch providing absolute path to pipewire-media-session
Date: Sun, 07 Jun 2020 18:29:10 +0000
Message-ID: <89611.c640259979@nixpkgs.nixlore.dev>
In-Reply-To: <89611@nixpkgs.nixlore.dev>
References: <89611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89611#issuecomment-640259979
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream had some feedback on the PR - as this change doesn't allow to run from the source folder anymore. @jtojnar, do you an idea if this can still be accomplished with meson somehow? If not, we should ship the patch inside nixpkgs.
