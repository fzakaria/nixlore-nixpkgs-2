From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Fri, 07 Oct 2022 08:17:36 +0000
Message-ID: <193929.c1271272433@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1271272433
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro Okay, would it work for you if you added your insights to Gentoo or Arch, and reworked this (or open a different) PR to refer people to these other resources? I'd go for the smallest possible change, e.g. adding a note in the first paragraph, something along the lines of:

> For detailed information on partitioning and formatting see the \<Gentoo\> and \<ArchLinux\> Wiki articles.

Maybe later Someone™ can later go through the instructions and remove generic bits which available and better maintained elsewhere.
