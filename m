From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter is unable to fetch a token if service starts before network is fully up
Date: Mon, 02 Jan 2023 20:40:54 +0000
Message-ID: <208797.c1369193814@nixpkgs.nixlore.dev>
In-Reply-To: <208797@nixpkgs.nixlore.dev>
References: <208797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208797#issuecomment-1369193814
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the unit depends on `After=network.target`, maybe there is something smarter to do.

`network-online.target` might be more suitable?

> `network-online.target` is a target that actively waits until the nework is "up", where the definition of "up" is defined by the network management software. Usually it indicates a configured, routable IP address of some kind.
https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
