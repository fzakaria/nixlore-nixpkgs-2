From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Tue, 27 Jul 2021 09:51:52 +0000
Message-ID: <125404.c887374356@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#issuecomment-887374356
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz yes, I no longer have the issue with the geoipupdater :+1: but I stumbled upon something else:
The example config for Grafana and Nginx does not seem to work as expected. When only using the provided config snippets nginx is unable to access the Grafana socket. It is easy to work around that by adding `users.users.nginx.extraGroups = [ "grafana" ];` to the config (and restarting nginx as NixOS does not pick that up itself) but I am not sure whether this should be handled automatically.

The rest seems to work as expected :)
