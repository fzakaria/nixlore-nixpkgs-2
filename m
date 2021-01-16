From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sat, 16 Jan 2021 16:49:36 +0000
Message-ID: <108063.c761595301@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-761595301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MultiMarkdown-6 looks like it could be good, thanks for pointing it out! One issue I noticed with it is the way it requires the crossreference anchor text to match the section heading text, which means if we switch to it and every time we change a section name, it would break the links to that section.

We can include an optional label in the heading if we refer to thing, to make these less likely to change. I'm not sure how it handles dead links, whether it fails the build or will just point into the void.
