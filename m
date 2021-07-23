From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.poppler-qt5: reduce the amount of patching done to `pyproject.toml`
Date: Fri, 23 Jul 2021 14:10:37 +0000
Message-ID: <128293.c885666808@nixpkgs.nixlore.dev>
In-Reply-To: <128293@nixpkgs.nixlore.dev>
References: <128293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128293#issuecomment-885666808
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eduardosm is this not required? Why was it added before? Will this cause regressions?

It was added because it was required with sip 5, but sip 6 does not seem to need it. In fact, the current `sip-include-dirs` value is wrong (directory changed after updating sip), so I believe sip 6 is ignoring it (or automatically falling back to the correct one).
