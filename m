From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 06 Oct 2022 15:51:14 +0000
Message-ID: <192285.c1270309656@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1270309656
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @illdefined A small design question: do you think an easy-mode option for reverse-proxying should be added (e.g. using nginx) with some sensible defaults if enabled and the ability to customize the resulting vhost? A lot of modules seem to contain it (e.g. bookstack, dolibarr, fluidd, matomo, nextcloud -- though the latter does only seem to support nginx from what I remember, and I had to hack it to make it work with Caddy)

I personally don’t like it that much because of the high variability of deployment environments. While the test and the config guide rely on nginx, my own playground uses HAProxy, which may be more difficult to configure but better suited to my needs.

I’ll give it some more thought.
