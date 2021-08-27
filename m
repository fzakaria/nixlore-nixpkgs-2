From: "comrade-meowski" <comrade-meowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird cannot install any extension
Date: Fri, 27 Aug 2021 22:03:43 +0000
Message-ID: <134433.c907499149@nixpkgs.nixlore.dev>
In-Reply-To: <134433@nixpkgs.nixlore.dev>
References: <134433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134433#issuecomment-907499149
X-GitHub-Login: comrade-meowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebuilding thunderbird with MOZ_REQUIRE_SIGNING= normal behaviour is only restored for _new_ profiles I create - annoyingly my existing profile (the one I care about, obviously) is still unable to install or activate addons/themes. 

It's not a Mozilla issue as the tar ball of 91 direct from them works fine. It seems to be a common artefact introduced into the distro release by - that I know of so far - NixOS, Slackware, Fedora and Ubuntu. Which is pretty weird.
