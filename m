From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Manual Section(s) have Contents not in Section Table of Contents
Date: Wed, 08 Feb 2023 00:59:47 +0000
Message-ID: <213690.c1421724262@nixpkgs.nixlore.dev>
In-Reply-To: <213690@nixpkgs.nixlore.dev>
References: <213690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213690#issuecomment-1421724262
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that usability suffers here, but I think it's a minor problem. If we rendered the manual on separate pages as done for Nix with mdBook, the navigation would work differently and you'd actually need content for the top level section, because otherwise that page would be empty (as is currently still the case for the Nix manual).

It may be simpler to move the chapter TOC after the top section. Then it's clear that the top section serves as an introduction, and one would navigate to it using the chapter heading.

If you find a quick fix - you'll have to dig into the build setup - I'll gladly review it.
