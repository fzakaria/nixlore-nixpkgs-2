From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python311Packages.werkzeug: 2.3.7 -> 3.0.1; python311Packages.flask: 2.3.3 -> 3.0.1; python311Packages.quart: 0.18.4 -> 0.19.4
Date: Fri, 26 Jan 2024 01:40:00 +0000
Message-ID: <258300.c1911272996@nixpkgs.nixlore.dev>
In-Reply-To: <258300@nixpkgs.nixlore.dev>
References: <258300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258300#issuecomment-1911272996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break powerdns-admin (@Flakebi @zhaofengli), because `flask-seasurf` (unmaintained since 2022), has failing tests, due to api breakage.
