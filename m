From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: Respect NIXOS_OZONE_WL
Date: Thu, 28 Mar 2024 13:24:18 +0000
Message-ID: <250178.c2025180650@nixpkgs.nixlore.dev>
In-Reply-To: <250178@nixpkgs.nixlore.dev>
References: <250178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250178#issuecomment-2025180650
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the purpose of satisfying my curiosity, did you see any performance improvements while running GitKraken with wayland instead of xwayland?

I haven't tried to measure, but there's not much of a difference in my experience.

My main reasons for using Wayland are 1) better support for multi-monitor mixed DPI setups, and 2) NVIDIA, where XWayland can have graphical issues or performance issues working around them.
