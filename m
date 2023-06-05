From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 05 Jun 2023 22:43:06 +0000
Message-ID: <222142.c1577578132@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1577578132
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not completely opposed to keeping the old final version around, but I'm not sure the benefits justify the added complexity as generally most packages maintain excellent downwards-compatibility.

The size of an `tlpdb.nix` containing just the updates would currently still be around 300k.

I can create a small poc PR tomorrow to see how much extra hassle having both releases simultaneously would be.
