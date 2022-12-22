From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-minimal: disable `noXlibs`
Date: Thu, 22 Dec 2022 12:24:24 +0000
Message-ID: <207105.c1362778404@nixpkgs.nixlore.dev>
In-Reply-To: <207105@nixpkgs.nixlore.dev>
References: <207105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207105#issuecomment-1362778404
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, until 3 months from now someone re-adds it because, well, why would you want X libs in a *minimal* profile?

We could decide that "minimal" means "no graphical stuff but don't go changing derivations to achieve that" **and document it**, but I don't know if that's what it should mean and I don't have much interest, so it seems better to just state this explicitly in the installer profile.
