From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Mon, 11 Jul 2022 09:02:40 +0000
Message-ID: <178579.c1180145989@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1180145989
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported three commits where we propagated six on master. I could imagine this being fallout from c838a3ac1e407d6890920f68ec9584abff5d566e, but that was like two months before the commits landed on python-updates. They would have been broken all along on release-22.05.
