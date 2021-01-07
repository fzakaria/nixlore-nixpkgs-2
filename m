From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 07 Jan 2021 04:49:33 +0000
Message-ID: <108063.c755881903@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-755881903
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now support for single page mode. The way it works is that it uses the order anchor references appear in toc.md to add the sections to the page.

Roadmap going forward:

- [ ] Man pages
- [ ] Better styling
- [ ] Expose all three types ( single, multi, manpage) manuals as attrpaths that can be built
