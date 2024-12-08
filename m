From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sun, 08 Dec 2024 17:42:47 +0000
Message-ID: <182218.c2526279369@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#issuecomment-2526279369
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asandikci The driver does not work on Wayland, unfortunately. You might have better luck with OpenTabletDriver (which supports everything on the Deco 01 V2 except tilt control.)
