From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1
Date: Mon, 03 Apr 2023 01:48:52 +0000
Message-ID: <224367.c1493522868@nixpkgs.nixlore.dev>
In-Reply-To: <224367@nixpkgs.nixlore.dev>
References: <224367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224367#issuecomment-1493522868
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems it builds here, but it does not work in sway.

You may force it to run on Xwayland by setting `QT_QPA_PLATFORM=xcb`
