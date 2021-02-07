From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable spice usb redirection when libvirtd is enabled
Date: Sun, 07 Feb 2021 06:46:03 +0000
Message-ID: <112051.c774615921@nixpkgs.nixlore.dev>
In-Reply-To: <112051@nixpkgs.nixlore.dev>
References: <112051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112051#issuecomment-774615921
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> programs.virt-manager.enable?

It's not as discoverable as virt-manager simply working out of the box, but it's a common pattern that programs on NixOS that need something extra (like access to system devices, setuid wrappers etc.) have their own `programs.*.enable` option.
