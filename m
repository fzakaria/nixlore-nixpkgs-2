From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle Docbook inclues in CommonMark
Date: Tue, 07 Sep 2021 14:20:38 +0000
Message-ID: <136987.c914347951@nixpkgs.nixlore.dev>
In-Reply-To: <136987@nixpkgs.nixlore.dev>
References: <136987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136987#issuecomment-914347951
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested converting `nixos/doc/manual/configuration/profiles.xml` and this is the result https://github.com/bobby285271/nixpkgs/commit/4c38d74dad1ccf8def5aaace413a683f7a901f51, I got something like:
```
&lt;xi:include href=<quote>all-hardware.section.xml</quote> /&gt;
```
The manual builds without errors, but the rendered content is a mess. Not sure if I am doing something wrong.
