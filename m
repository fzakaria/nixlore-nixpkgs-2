From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: Add Wayland support; format drv
Date: Fri, 07 Apr 2023 16:49:22 +0000
Message-ID: <221180.c1500455806@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180#issuecomment-1500455806
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocfox I formatted with nixpkgs-format, as that, afaik, is the preferred format. I don’t always agree with its style, but it does make for consistency and something to default to in formatting discussions.

@erictapen I am also running Sway, and had verified by launching and checking in `swaymsg -t get_tree` that Factorio’s window has `"shell": "xdg_shell"` rather than XWayland; I have just re-verified. Note it needs Factorio 1.1.77 (currently experimental).
