From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tippecanoe: 1.35.0 -> 1.36.0
Date: Thu, 25 Nov 2021 20:49:02 +0000
Message-ID: <96409.c979463155@nixpkgs.nixlore.dev>
In-Reply-To: <96409@nixpkgs.nixlore.dev>
References: <96409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96409#issuecomment-979463155
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having worked a bit more with aarch64 packages now, there are quite a few which have slight disagreements in float precision with "expected" results that were presumably generated on x86. I think this is due to the existence of the x87 80bit extended precision mode.

Short answer: yes, but I would raise the issue upstream too if it isn't already.
