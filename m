From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 16:31:58 +0000
Message-ID: <108791.c778802148@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778802148
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just released [yabridge 3.0.0](https://github.com/robbert-vdh/yabridge/releases/tag/3.0.0) with a _lot_ of important new features, fixes and improvements including the first ever Linux <-> Windows VST3 plugin bridge. I saw that the package created by @MetaDark for yabridge 2.2.1 has not been merged yet, but please let me know if you want to update the yabridge and yabridgectl packages for yabridge 3.0.0 and need any help! One additional dependency is now a patched version of the VST3 SDK which is patched to compile under winegcc and with support for Meson. I'm not quite sure how Nix packaging handles those things.
