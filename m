From: "AnhQuanTrl" <AnhQuanTrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Sun, 12 Nov 2023 15:52:28 +0000
Message-ID: <243671.c1807166024@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1807166024
X-GitHub-Login: AnhQuanTrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone. I have been able to fix this issue. Documenting it here in case someone in the future would need. The issue is due to Wayland (sigh). I am using Gnome with GDM. When I logged in, I need to switch session from `gnome` to `gnome-xorg`. Afterward, I fired up the terminal and execute `VBoxClient --vmsvga` and it worked!!!
I am now able to use multiple screens feature as well as auto resizing.
