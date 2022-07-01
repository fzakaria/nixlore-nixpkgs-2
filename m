From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdwarf_0_4: 0.4.0 -> 0.4.1
Date: Fri, 01 Jul 2022 11:54:52 +0000
Message-ID: <179620.c1172265661@nixpkgs.nixlore.dev>
In-Reply-To: <179620@nixpkgs.nixlore.dev>
References: <179620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179620#issuecomment-1172265661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This commit should fix #177227 

Not really. There are no reverse dependencies for `libdwarf_0_4`. All the packages reference `libdwarf` which was neither patched nor marked with knownVulnerabiltiies.
