From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python311Packages.werkzeug: 2.3.7 -> 3.0.1; python311Packages.flask: 2.3.3 -> 3.0.1; python311Packages.quart: 0.18.4 -> 0.19.4
Date: Wed, 28 Feb 2024 22:55:46 +0000
Message-ID: <258300.c1970056767@nixpkgs.nixlore.dev>
In-Reply-To: <258300@nixpkgs.nixlore.dev>
References: <258300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258300#issuecomment-1970056767
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break powerdns-admin (@Flakebi @zhaofengli), because `flask-seasurf` (unmaintained since 2022), has failing tests, due to api breakage.

Thanks for the heads-up. A fix is in #292178.
