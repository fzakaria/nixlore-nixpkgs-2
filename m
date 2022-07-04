From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 23:38:03 +0000
Message-ID: <179822.c1174460452@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#issuecomment-1174460452
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `--with-system-icu` and `--with-system-nspr` should be possible. We do use that on `buildMozillaMach`, also for 91 and 102 ESR releases. But we also only build for the two Linux targets.
