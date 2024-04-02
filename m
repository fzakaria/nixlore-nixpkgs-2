From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Tue, 02 Apr 2024 16:39:53 +0000
Message-ID: <254614.c2032545095@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-2032545095
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a new discovery! The problem only occurs when using the open kernel module for NVIDIA, which make kind of sense.

Maybe there should be a check that open and powerManagement.enable are not enabled at the same time.

Edit: Hibernation working too
