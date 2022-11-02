From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: 1.1.1 -> 1.1.2
Date: Wed, 02 Nov 2022 14:26:22 +0000
Message-ID: <196801.c1300526615@nixpkgs.nixlore.dev>
In-Reply-To: <196801@nixpkgs.nixlore.dev>
References: <196801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196801#issuecomment-1300526615
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So should we add `time.timeZone = "UTC"` to the test or should we ignore the errors until it is fixed upstream?
Regarding `unrar`, bazarr 1.1.3 added support for `unar`, so I think it's safer to switch to it when it's released.
