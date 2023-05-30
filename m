From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-session: 4.18.2 -> 4.18.3
Date: Tue, 30 May 2023 10:01:43 +0000
Message-ID: <234970.c1568152898@nixpkgs.nixlore.dev>
In-Reply-To: <234970@nixpkgs.nixlore.dev>
References: <234970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234970#issuecomment-1568152898
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test xfce

:upside_down_face: Sounds like we don't need to fix anything in [`libxfsm/xfsm-shutdown-common.h`](https://gitlab.xfce.org/xfce/xfce4-session/-/blob/xfce-4.18/libxfsm/xfsm-shutdown-common.h), looking at [this](https://gitlab.xfce.org/xfce/xfce4-session/-/blob/xfce-4.18/xfce4-session/xfsm-shutdown.c#L224) it doesn't sound like we will hit the fallback code.
