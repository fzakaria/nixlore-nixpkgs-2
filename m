From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix 22.11 release notes
Date: Sun, 04 Dec 2022 21:48:51 +0000
Message-ID: <203665.c1336525457@nixpkgs.nixlore.dev>
In-Reply-To: <203665@nixpkgs.nixlore.dev>
References: <203665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203665#issuecomment-1336525457
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a relief. I still think this PR is worth merging, though; better be explicit when we can afford it.

In fact I did it on purpose because I've seen this `[](#opt-...` pattern on quite a lot of occasions and I knew that it rendered to `<xref linkend=` correctly. Also to be crystal clear: yes, I actually looked at the rendered HTML before submitting my PR!

But fine by me to merge this.

Btw as a side-note, if we go away from docbook at some point, we'll need to fix whatever markdown renderer we'll end up with accordingly or fix all remaining occurrences :shrug:
