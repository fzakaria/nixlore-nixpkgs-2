From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Fri, 10 Jul 2020 15:52:10 +0000
Message-ID: <92219.c656747762@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-656747762
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm totally okay with someone mirroring things in `nixpkgs` as long as it doesn't preclude use of the overlay,

I am willing to invest the time to prepare a base set of packages (probably everything necessary for OpenCL) and maintain it. I'll try to stay as closely to your packages so that it would be easy override things with your overlay.

Let me make a draft PR. Is it ok to ping you once it's done?

> but perhaps this is a case where we could talk about an external overlay in the `nixpkgs` manual?

:+1: nixos-rocm is a great addition to the ecosystem. I think some of my colleagues were jealous how easy it is to use ROCm on NixOS. It would be great if it was featured more prominently.
