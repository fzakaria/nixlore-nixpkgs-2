From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some pitfalls from the Raspberry Pi 4 specific sd image
Date: Sun, 21 Jun 2020 21:00:36 +0000
Message-ID: <90119.c647181013@nixpkgs.nixlore.dev>
In-Reply-To: <90119@nixpkgs.nixlore.dev>
References: <90119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90119#issuecomment-647181013
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this is meant to produce an official image for a popular platform that is hard to get a setup.

Though it seems to me the question is loaded. Are you trying to mount an argument for NixOS/rfcs#70 out of this? Because I would agree this system-specific image shouldn't be part of Nixpkgs, but pragmatically speaking there was no other way to get the organization's Hydra building the images at the moment it was conceived. In my opinion this is a shining example of churn that I don't want to see inside of Nixpkgs.

Note that [on the original PR adding this system I voiced my concerns](https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-529167953).

While this is not something I want to see as part of Nixpkgs, and this is intended to be removed as soon as the generic image can boot on this dreadfully annoying piece of non-standard hardware, it **is** the most common gateway into getting a foothold in NixOS on ARM. It needed some maintenance, so I did it, instead of having to support user after user falling into the same pitfalls.
