From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] gstreamer: 1.16.2 -> 1.18.2
Date: Wed, 17 Mar 2021 17:34:56 +0000
Message-ID: <116641.c801274731@nixpkgs.nixlore.dev>
In-Reply-To: <116641@nixpkgs.nixlore.dev>
References: <116641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116641#issuecomment-801274731
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that these are really new failures?

It seems like hydra doesn't show gst_all_1.gst-plugins-good at all for aarch64: https://hydra.nixos.org/job/nixos/release-20.09/nixpkgs.gst_all_1.gst-plugins-good.aarch64-linux

But I see it for x86 https://hydra.nixos.org/job/nixos/release-20.09/nixpkgs.gst_all_1.gst-plugins-good.x86_64-linux

I don't know why that is, but that's the source that the bot used when it called it a "new failure". But it might not actually be new at all.

And the viber error is clearly unrelated. I'd tentatively say LGTM?
