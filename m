From: "iNecas" <iNecas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes at start or intermittently - Wayland/XWayland
Date: Tue, 17 May 2022 15:02:57 +0000
Message-ID: <173385.c1128983627@nixpkgs.nixlore.dev>
In-Reply-To: <173385@nixpkgs.nixlore.dev>
References: <173385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173385#issuecomment-1128983627
X-GitHub-Login: iNecas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the core dump and digging a bit deeper led me to https://github.com/vector-im/element-desktop/issues/691 and https://github.com/vector-im/element-web/issues/21996 and finally to https://gitlab.gnome.org/GNOME/libnotify/-/issues/25/.

I can see that libnotify got update on my system during last upgrade `libnotify: 0.7.9 → 0.7.11` so this is most likely the cause.
