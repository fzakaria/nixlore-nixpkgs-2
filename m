From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to export drawio diagram using the CLI
Date: Wed, 23 Aug 2023 19:18:16 +0000
Message-ID: <250986.c1690509738@nixpkgs.nixlore.dev>
In-Reply-To: <250986@nixpkgs.nixlore.dev>
References: <250986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250986#issuecomment-1690509738
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I'm running XWayland and when I launched the app with `NIXOS_OZONE_WL=1` the app failed to convert to svg. This issue **_could be_** linked to the one you already open for drawio crashing under Wayland and more globally the whole mess around electron breaking. 
I will push the last update soon, let me know if it resolves the problem.

**EDIT**: After testing with the latest version, the problem still occurs :cry:
