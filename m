From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.11] pipewire: fix pipewire-rs builds
Date: Wed, 22 Feb 2023 15:05:16 +0000
Message-ID: <217105.c1440217936@nixpkgs.nixlore.dev>
In-Reply-To: <217105@nixpkgs.nixlore.dev>
References: <217105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217105#issuecomment-1440217936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So like this?  I verified that it fixes build of `helvum` and `ashpd-demo`, and thus probably all these pipewire-rs regressions.  (checked this PR rebased on release-22.11)
