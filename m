From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clapper should depend on gstreamer-vaapi for hardware acceleration
Date: Wed, 16 Feb 2022 14:02:44 +0000
Message-ID: <159952.c1041523047@nixpkgs.nixlore.dev>
In-Reply-To: <159952@nixpkgs.nixlore.dev>
References: <159952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159952#issuecomment-1041523047
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed: As of gstreamer 1.20, Clapper is using va264dec (hardware accelerated) rather than openh264dec (software). The CPU usage is low and seek time is imperceptible.
