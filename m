From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Mon, 09 Dec 2024 04:02:56 +0000
Message-ID: <182218.c2526818795@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#issuecomment-2526818795
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asandikci Yes, the driver works well on X11. "Tilt control" refers to the tablet measuring the angle the drawing pen is to the surface of the tablet: if the pen is perpendicular to the tablet or if the pen is tilted towards the tablet. This enables art programs to give finer control of brushstrokes when drawing. (When drawing with pencil on real paper, holding the pencil perpendicular to the page results in a different-looking mark than holding the pencil at an angle to the paper. Tilt control emulates that in software.)
