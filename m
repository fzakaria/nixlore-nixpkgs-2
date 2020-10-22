From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.10.2 -> 2.10.4 (CVE-2020-15999)
Date: Thu, 22 Oct 2020 09:43:40 +0000
Message-ID: <101199.c714370999@nixpkgs.nixlore.dev>
In-Reply-To: <101199@nixpkgs.nixlore.dev>
References: <101199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101199#issuecomment-714370999
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reverted my backports in e9600daab3decf4b9f2bd472f5c93e627a240ea8, 9641db654f2e4cc482c080835243345a472644c5, as they broke at least ghostscript and therefore broke basically anything desktop related…
