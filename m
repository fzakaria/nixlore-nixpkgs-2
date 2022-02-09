From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] firefox, firefox-bin: 96.0.3 -> 97.0; firefox-esr: 91.5.1esr -> 91.6.0esr
Date: Wed, 09 Feb 2022 12:13:18 +0000
Message-ID: <158663.c1033696642@nixpkgs.nixlore.dev>
In-Reply-To: <158663@nixpkgs.nixlore.dev>
References: <158663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158663#issuecomment-1033696642
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nss changelogs are [here](https://firefox-source-docs.mozilla.org/security/nss/releases/index.html) now.

I'd say backporting recent nss releases as the default is probably fine, but we aren't missing any crucial bugfixes if we don't AFAICT.

I did that in #158686, but that doesn't really help us for this situation we're stuck in with firefox right now. Except if we want to go  directly to release-21.11 with it (or just merge it into this PR).
