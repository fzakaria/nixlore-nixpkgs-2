From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Mon, 13 Feb 2023 11:40:00 +0000
Message-ID: <215571.c1427798409@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1427798409
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the opened issue. They have an [ongoing refactoring to replace their net module all together](https://github.com/canonical/cloud-init/blob/main/WIP-ONGOING-REFACTORIZATION.rst). And following what was said there, its goal is to:

> shift the duty of knowing what is the correct dhcp client onto the distro classes

Issue did get closed as invalid, my guess is that i said NixOS as the distro, which made it an auto-close, even if it was said to be a valid issue.

Not quite sure what to make of this. As it is first said to be on the distro level to solve with the refactor, but also it is a valid problem, but also got closed as invalid.
