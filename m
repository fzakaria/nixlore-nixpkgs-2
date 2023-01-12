From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.siuba: init at 0.4.2
Date: Thu, 12 Jan 2023 01:21:08 +0000
Message-ID: <210154.c1379689215@nixpkgs.nixlore.dev>
In-Reply-To: <210154@nixpkgs.nixlore.dev>
References: <210154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210154#issuecomment-1379689215
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review pr 210154` ran successfully. @bcdarwin do you know how to add an additional package to the review shell, I was unable to import `siuba` due to `numpy` not being in the shell

That's weird as `numpy` is propagated -- are you sure `numpy` isn't broken due to the usual issue (not sure if there is an open issue for this) of `nixpkgs-review` creating a shell mixing python 3.9 and 3.10 packages?
