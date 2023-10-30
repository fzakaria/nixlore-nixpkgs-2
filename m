From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Mon, 30 Oct 2023 03:42:43 +0000
Message-ID: <242359.c1784428484@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1784428484
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@J-Swift thanks for sharing your findings! Because of the nuance with environment variables to *actually* get these libraries to work at runtime, I think I should also define a nixos module like `hardware.intelGPU.enable = true;` that sets these by default. That can be a follow up PR

I'm hoping to test myself this week, and finally mark this PR ready. I'm not sure if the ffmpeg maintainers will like having a change like this so close to 23.11 feature freeze, so I'll probably leave the `mfx -> vpl` change out of the ffmpeg package. @Atemu any thoughts?
