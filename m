From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: create nvidia devices properly when multiple gpus exist
Date: Tue, 12 Jul 2022 04:45:13 +0000
Message-ID: <126604.c1181308816@nixpkgs.nixlore.dev>
In-Reply-To: <126604@nixpkgs.nixlore.dev>
References: <126604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126604#issuecomment-1181308816
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like having intel integrated + nvidia I am hitting a problem like this (and didn't use to), but I ma not sure if that laptop situation is analogous to the eGPU one described here.

I am in the same boat as well. Even after making use of this PR, even though it cleared up the udev errors, I am still unable to use the HDMI output except with retroarch in vulkan mode from a VT (who knows why), and even then the HDMI audio doesn't work at all.
