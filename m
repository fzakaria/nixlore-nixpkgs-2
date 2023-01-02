From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-exporters: fix rspamd exporter
Date: Mon, 02 Jan 2023 10:10:04 +0000
Message-ID: <208715.c1368802244@nixpkgs.nixlore.dev>
In-Reply-To: <208715@nixpkgs.nixlore.dev>
References: <208715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208715#issuecomment-1368802244
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we may want to consider removing this exporter since rspamd supports prometheus metrics on its own: https://rspamd.com/doc/modules/metric_exporter.html

cc @WilliButz for opinions.
