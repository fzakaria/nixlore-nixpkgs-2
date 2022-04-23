From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: overzealous hsts header usage
Date: Sat, 23 Apr 2022 22:14:18 +0000
Message-ID: <169465.c1107657619@nixpkgs.nixlore.dev>
In-Reply-To: <169465@nixpkgs.nixlore.dev>
References: <169465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169465#issuecomment-1107657619
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to hear that it is different in master, but it is not just onion services, many internal services lack tls because the vpn or tls termination is done downstream and nextcloud only speaks http. I would expect we want a single boolean to turn on/off tls, no?
