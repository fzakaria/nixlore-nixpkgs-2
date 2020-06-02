From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node packages include peer dependencies
Date: Tue, 02 Jun 2020 10:44:48 +0000
Message-ID: <89269.c637454169@nixpkgs.nixlore.dev>
In-Reply-To: <89269@nixpkgs.nixlore.dev>
References: <89269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89269#issuecomment-637454169
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terlar, in the case of a "cli" node package it makes totally sense, in my opinion, to have it wrapped the way you do it. Maybe if we duplicate the package under another name and give it a "-bin" suffix, or the like. To make it clear that this is bundled and executable.

That way the package could be used "bundled" as a cli application as well as a simple node-module. What do you think?
