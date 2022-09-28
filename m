From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Wed, 28 Sep 2022 12:52:53 +0000
Message-ID: <192733.c1260862737@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1260862737
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty for the PR. I was actually thinking of removing that rtp attribute, I cargo culted it. I haven't understood why it was building twice despite your detailed explanation (sry I am dumb :'( ) ? dont we use only the resulting plugin ?
What initial problem did you have, is that the interaction of a plugin with tmux ? is there some test that could have caught the issue ?
