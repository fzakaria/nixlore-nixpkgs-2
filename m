From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Tue, 04 Oct 2022 21:59:55 +0000
Message-ID: <109546.c1267625511@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-1267625511
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ideally the greeter would start `systemctl start --user wayland-session.service` and then the user decides what service is an alias for wayland-session.service (or another name).

this can be made (I've had a sway setup like that on another distro)
