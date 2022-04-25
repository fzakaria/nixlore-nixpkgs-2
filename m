From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: use systemctl restart during activation.
Date: Mon, 25 Apr 2022 07:34:27 +0000
Message-ID: <170210.c1108185510@nixpkgs.nixlore.dev>
In-Reply-To: <170210@nixpkgs.nixlore.dev>
References: <170210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170210#issuecomment-1108185510
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the change on my home servers, and confirmed that it cuts the downtime/terminal freeze period from tens of seconds to ~nothing when the config change requires restarting a lot of services.
