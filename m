From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `chromium-110.0.5481.177` is not supported on `x86_64-darwin`
Date: Wed, 08 Mar 2023 20:15:38 +0000
Message-ID: <220169.c1460809029@nixpkgs.nixlore.dev>
In-Reply-To: <220169@nixpkgs.nixlore.dev>
References: <220169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220169#issuecomment-1460809029
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> chromium-110.0.5481.177 is not supported on x86_64-darwin

Yes

> I do not directly reference the chromium package in my configs, so I'm having trouble finding where any reference to that package is coming from.

Can't really help with that.
I guess you'll unfortunately have to use `--show-trace` and sort through that.
Grepping for `chromium` in Nixpkgs might also help.

Mind if we close this issue as I don't see anything actionable for Nixpkgs here?
(We can also leave it open for a few days in case this is related to a recent Nixpkgs change that someone else might know about but I don't have time for this anyway and such issues tend to bitrot.)
