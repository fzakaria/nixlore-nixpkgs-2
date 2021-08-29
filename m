From: "fungalcofe" <fungalcofe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma, plausible: make epmd dependency more explicit
Date: Sun, 29 Aug 2021 15:02:23 +0000
Message-ID: <135878.c907806898@nixpkgs.nixlore.dev>
In-Reply-To: <135878@nixpkgs.nixlore.dev>
References: <135878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135878#issuecomment-907806898
X-GitHub-Login: fungalcofe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only hidden dependency, an open `epmd` service could be a security issue, granting shell access as user running service (or maybe more).
