From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add a module similar to sonarr/radarr/lidarr
Date: Fri, 01 Apr 2022 18:42:19 +0000
Message-ID: <166851.c1086219050@nixpkgs.nixlore.dev>
In-Reply-To: <166851@nixpkgs.nixlore.dev>
References: <166851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166851#issuecomment-1086219050
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use a bind mount instead? Systemd will do the right thing and wait for the bind mount and take care of permissions before starting the service.
