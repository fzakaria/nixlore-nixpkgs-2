From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.draftjs-exporter: 2.1.7 -> 5.0.0
Date: Fri, 12 May 2023 05:56:04 +0000
Message-ID: <231396.c1545209720@nixpkgs.nixlore.dev>
In-Reply-To: <231396@nixpkgs.nixlore.dev>
References: <231396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231396#issuecomment-1545209720
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

draftjs-exporter was specifically packaged as a dependency to `python3Packages.wagtail`. Upstream wagtail depends on draftjs-exporter>=2.1.5,<3.0 so we should make sure it works with 5.0.0 before updating it in nixpkgs.
