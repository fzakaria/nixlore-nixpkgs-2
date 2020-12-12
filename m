From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 12 Dec 2020 12:37:46 +0000
Message-ID: <104810.c743749866@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743749866
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "secret agent" is a component of plasma-nm: it's a KDED applet. KDED is not starting (or crashing at start-up) again, just as it does with almost every Plasma update. I usually notice that it has crashed because global keyboard shortcuts stop working, but it seems that feature has been separated from KDED because shortcuts still work. See #105994.
