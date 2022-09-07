From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build tor-browser-bundle-bin: 404
Date: Wed, 07 Sep 2022 13:57:51 +0000
Message-ID: <190045.c1239428440@nixpkgs.nixlore.dev>
In-Reply-To: <190045@nixpkgs.nixlore.dev>
References: <190045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190045#issuecomment-1239428440
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a recurring issue with the bundle.   I believe there are already a few fallback URLs but perhaps they all adhere to the policy of removing all but the latest release?  I understand that upstream strongly prefers users always run the latest version.

To avoid build failures I suppose you could try re-enabling Hydra caching (if it's still disabled) but that incurs the risk of letting users run outdated versions for longer.
