From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop takes 30s to show the main window with pipewire
Date: Sun, 29 Aug 2021 11:26:56 +0000
Message-ID: <128514.c907775689@nixpkgs.nixlore.dev>
In-Reply-To: <128514@nixpkgs.nixlore.dev>
References: <128514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128514#issuecomment-907775689
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get some logs from pipewire, pipewire-media-session and pipewire-pulse from, when this happens? They should show up in `journalctl --user`.
