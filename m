From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Tue, 30 Nov 2021 21:48:33 +0000
Message-ID: <147506.rc759686000@nixpkgs.nixlore.dev>
In-Reply-To: <147506.rc759597696@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev> <147506.rc759597696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#discussion_r759686000
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/prometheus_exporter_version b/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/prometheus_exporter_version
> @@ -0,0 +1 @@
> +0.5.0

It's imported from the plugin's repo by the `update.py` script and read by the `Gemfile`.
