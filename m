From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: cleanup, use autoPatchelfHook
Date: Mon, 25 Sep 2023 15:15:20 +0000
Message-ID: <256292.c1733927567@nixpkgs.nixlore.dev>
In-Reply-To: <256292@nixpkgs.nixlore.dev>
References: <256292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256292#issuecomment-1733927567
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch. Screensharing needs pipewire on the library RPATH, so I added that. Also added curl that's used by telemetry stuff.
