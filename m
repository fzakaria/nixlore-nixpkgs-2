From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-sachet: init at 0.3.1
Date: Thu, 15 Jul 2021 17:54:48 +0000
Message-ID: <129753.c880898418@nixpkgs.nixlore.dev>
In-Reply-To: <129753@nixpkgs.nixlore.dev>
References: <129753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129753#issuecomment-880898418
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This isn't a prometheus exporter though, it's meant to be used with webhooks and doesn't scrape anything, as exporter does, it only exposes SMS providers to prometheus. I put it under prometheus as it's rigged up to reply to alertmanager webhooks queries only.
