From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sun, 14 Nov 2021 15:29:52 +0000
Message-ID: <143885.c968312799@nixpkgs.nixlore.dev>
In-Reply-To: <143885@nixpkgs.nixlore.dev>
References: <143885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885#issuecomment-968312799
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The kernel calls them reset controllers.

I've rebased the commit and put the module under its own section, with an explanation. Does it look better now?

> I guess as long as the main use-cases work (building the published iso images and the sd images) it's fine?

I guess. I've re-verified that creating `sd-image-aarch64.nix` still works with this commit.
