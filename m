From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 22:27:15 +0000
Message-ID: <151902.c1019580394@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019580394
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 What GPU/GPU driver are you using? I'm an Vega 8/amdgpu and haven't had any regressions. Although `sway --version` does show "sway version 1.8-dev" instead of 1.7 . probably an issue with the release commit.

I've been using chromium and several Electron apps like VScode, Electronmail, and Freetube and they all seem to work so they must all be defaulting to XWayland.

The only thing I have noticed is that the new `render_bit_depth` option does not result in the GPU/display actually switching to a 10 bit profile; drm_info still shows the current  bpc as 8. Even with the verbose and debug flags I don't see any errors related to switching the render/display profile so I'm not sure what the issue is.
