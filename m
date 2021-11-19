From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Fri, 19 Nov 2021 01:48:57 +0000
Message-ID: <146568.c973652967@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-973652967
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My original rationale for the change was to make the package more modular, though I falsely assumed that wayland and x11 support should be mutually exclusive. This is definitely better than my approach, but I think it is preferable to enable only one backend by default and have another package in all-packages.nix for enabling the wayland backend similar to how other dual backend applications are packaged (i.e firefox-wayland, pass-wayland, etc).
