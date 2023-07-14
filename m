From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Fri, 14 Jul 2023 14:20:11 +0000
Message-ID: <243071.c1635934661@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1635934661
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the Atik drivers build now, they do not run correctly as at runtime `libudev.so.1` and `libflycapture.so.2` are not found. I, too, would like to have some help of a cmake expert :sweat_smile:
