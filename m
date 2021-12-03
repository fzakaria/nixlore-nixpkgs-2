From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: use sh instead of /bin/sh by default
Date: Fri, 03 Dec 2021 08:17:40 +0000
Message-ID: <120501.c985304817@nixpkgs.nixlore.dev>
In-Reply-To: <120501@nixpkgs.nixlore.dev>
References: <120501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120501#issuecomment-985304817
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some makefiles support `V=1` to output the arguments. This might be helpful to see why it sh receives too many arguments (or environment variables).
