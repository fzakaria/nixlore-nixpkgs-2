From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] lldpd: add patch for CVE-2020-27827
Date: Fri, 18 Jun 2021 21:29:41 +0000
Message-ID: <127053.c864284157@nixpkgs.nixlore.dev>
In-Reply-To: <127053@nixpkgs.nixlore.dev>
References: <127053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127053#issuecomment-864284157
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be tempted to give it the bump to 1.0.9 in fear of accidentally adding an invalid `free()` aka (CWE-763 https://cwe.mitre.org/data/definitions/763.html)
