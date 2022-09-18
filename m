From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Sun, 18 Sep 2022 06:50:46 +0000
Message-ID: <191339.c1250205225@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1250205225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reproduced the same on Hydra.  It could be due to rosetta emulation.  Right now on Hydra there's only one small builder that's native x86_64-darwin (and I wonder if it even works at this very moment).  Then we have several `hetzner-m1-*` machines building both platforms.

EDIT: yes, that x86_64-machine doesn't work now, though IIRC it did recently (days ago at most) so that might be a temporary state.  https://hydra.nixos.org/queue-runner-status
