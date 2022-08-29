From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: update mime types
Date: Mon, 29 Aug 2022 06:21:27 +0000
Message-ID: <188537.c1229829100@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537#issuecomment-1229829100
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is needed to enable gzip/brotli compression working for these file types - https://github.com/NixOS/nixpkgs/pull/188002
Values for `brotli_types/gzip_types` are from here - https://github.com/h5bp/server-configs-nginx/blob/main/h5bp/web_performance/compression.conf
