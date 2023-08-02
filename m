From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-agent: ships without web ui
Date: Wed, 02 Aug 2023 09:26:11 +0000
Message-ID: <246742.c1661858820@nixpkgs.nixlore.dev>
In-Reply-To: <246742@nixpkgs.nixlore.dev>
References: <246742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246742#issuecomment-1661858820
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually patched things in `package.json` to bump `@grafana/ui` to a more recent version, compatible with the react version that's mentioned in `package.json`, but ugh, I'm not really sure why it's that way. I'll ask upstream.
