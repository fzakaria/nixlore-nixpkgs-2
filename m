From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Nvidia GBM patches for Sway
Date: Wed, 20 Oct 2021 17:50:05 +0000
Message-ID: <142234.c947899879@nixpkgs.nixlore.dev>
In-Reply-To: <142234@nixpkgs.nixlore.dev>
References: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234#issuecomment-947899879
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all the relevant patches

What are the relevant patches?

> Though Sway developers reject to support the proprietary driver

My understanding is that they will close issues about anything relating to using the proprietary drivers, and that they will not accept driver-specific code.
If the NVIDIA driver implements things that Sway needs, Sway will work. The latest version of the driver supposedly does.

It looks like the NVIDIA forum post you linked to shows installing pre-release versions of libraries. Nixpkgs generally doesn't have pre-release versions of packages, so it will likely work once every library update necessary is released and is updated in Nixpkgs.
