From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Thu, 15 Jul 2021 22:26:44 +0000
Message-ID: <123378.c881050611@nixpkgs.nixlore.dev>
In-Reply-To: <123378@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#issuecomment-881050611
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Isn't there still a `sip_4`? Is that one being grandfathered in?

I'm using a package (from ROS) which requires patching to use with SIP 4, but is not yet ready for SIP 6. SIP 5 support (for Arch) was added, so that would be the sweet spot for me.

The package: https://github.com/ros-visualization/python_qt_binding/blob/main/cmake/sip_configure.py

The patching: https://github.com/lopsided98/nix-ros-overlay/blob/54fb4baeb206eead92ba68a9a593c3607c1c4f8c/distros/distro-overlay.nix#L230-L250
