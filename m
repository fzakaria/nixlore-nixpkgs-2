From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numberstation: 1.1.0 -> 1.2.0
Date: Sat, 08 Oct 2022 14:15:24 +0000
Message-ID: <190881.c1272329892@nixpkgs.nixlore.dev>
In-Reply-To: <190881@nixpkgs.nixlore.dev>
References: <190881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190881#issuecomment-1272329892
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the buildPythonApplication's updateScript does not likely [support](https://github.com/NixOS/nixpkgs/blob/1302a0089e221b8240ba7feb1be87c05fcbc70ba/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py#L233) fetchFromSourcehut :thinking: I guess manually add a update script for this package will be okay, e.g. gitUpdater
