From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: pin Python to 3.9
Date: Mon, 04 Jul 2022 11:00:47 +0000
Message-ID: <178854.c1173679450@nixpkgs.nixlore.dev>
In-Reply-To: <178854@nixpkgs.nixlore.dev>
References: <178854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178854#issuecomment-1173679450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not so sure about that, this would semantically imply that Friture also works fine with other Python versions (just like Element works with various Electron versions), which it doesn't

No, it doesn't imply that but it keeps things easier to overwrite. Everything that is done in a let in is basically hardcoded and is usually harder to overwrite. We do such pinning all over the place.
