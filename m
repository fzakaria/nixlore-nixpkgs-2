From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reportlab: drop tests on aarch64-darwin
Date: Fri, 16 Sep 2022 12:59:54 +0000
Message-ID: <191460.c1249337187@nixpkgs.nixlore.dev>
In-Reply-To: <191460@nixpkgs.nixlore.dev>
References: <191460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191460#issuecomment-1249337187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It complained during build, not during tests, so I dug into the setup.py and removed the special casing that tried to download stuff. See #191485.
