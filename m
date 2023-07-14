From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indi: 1.9.8 -> 2.0.2, fix udev and libraw linking, enable Atik, Pentax and SX driver
Date: Fri, 14 Jul 2023 17:50:29 +0000
Message-ID: <243071.c1636189589@nixpkgs.nixlore.dev>
In-Reply-To: <243071@nixpkgs.nixlore.dev>
References: <243071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243071#issuecomment-1636189589
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver and the indiserver just run fine and I am able to connect to the telescope mount via a RS232 port. However, I cannot connect to any of the cameras via USB (v4l2_ccd gives `/dev/video0: no such device` and the Atik driver (`atik_ccd`) is also not finding the camera although they show up correctly with `lsusb`. I am not sure if this is an issue with the drivers, though. @realsnick were you ever able to use USB equipment with INDI?
