From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: Apply patch for mozbz#1803016
Date: Wed, 19 Apr 2023 13:18:11 +0000
Message-ID: <227045.c1514721542@nixpkgs.nixlore.dev>
In-Reply-To: <227045@nixpkgs.nixlore.dev>
References: <227045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227045#issuecomment-1514721542
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to also backport [hg.mozilla.org/integration/autoland/rev/ddba22b4de24](https://hg.mozilla.org/integration/autoland/rev/ddba22b4de24) to cover other crashes caused by the wayland client log handler?

If this is really causing crashes for people, we can backport it. Ideally, someone would link a crashreport in that case.
