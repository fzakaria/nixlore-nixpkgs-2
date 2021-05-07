From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Fri, 07 May 2021 14:08:19 +0000
Message-ID: <121972.c834432543@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-834432543
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd were to be updated to v248, another issue I'd try to fix before the freeze is: https://github.com/NixOS/nixpkgs/issues/73095. This is to avoid an ominous warning message on each boot.

@jtojnar Can you take a look at the situation with gdm? v40 supposedly fixed the race condition in the graphics init, but the NixOS test still times out if I remove udev-settle from `display-manager`.
