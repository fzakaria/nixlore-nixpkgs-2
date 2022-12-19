From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrgb-plugin-hardwaresync,openrgb-plugin-effects: init at 0.8
Date: Mon, 19 Dec 2022 15:40:27 +0000
Message-ID: <206404.c1357860615@nixpkgs.nixlore.dev>
In-Reply-To: <206404@nixpkgs.nixlore.dev>
References: <206404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206404#issuecomment-1357860615
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I'll add a `withPlugins` attribute or a `plugins` parameter. Too bad it requires rebuilding. I guess I could add a top-level `openrgb-with-all-plugins`
