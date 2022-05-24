From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20211223.2.37be4c3 -> 20220503.1550.0f35faa
Date: Tue, 24 May 2022 15:30:00 +0000
Message-ID: <174275.c1136077735@nixpkgs.nixlore.dev>
In-Reply-To: <174275@nixpkgs.nixlore.dev>
References: <174275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174275#issuecomment-1136077735
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked around in src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc, and found that the xkb config path is unfortunately hardcoded, no wonder why setting QT_XKB_CONFIG_ROOT did not work.
