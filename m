From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 20 Jul 2021 01:16:30 +0000
Message-ID: <129506.c882970581@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-882970581
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anything that can be improved about the staging flow to handle this situation? Some fixes, like the `alsa` bump here, affect a large portion of NixOS users with a relatively severe issue. But these fixes are then held back for weeks by PR's that may cause many rebuilds but are just bumps that don't have much tangible consequence, relatively speaking, for users.

I'd imagine multiple staging flows would be much too complicated to be worth it, as well as causing more large rebuilds. But maybe something else can be done?
