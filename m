From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trafficserver: init at 9.0.0
Date: Thu, 25 Feb 2021 02:23:48 +0000
Message-ID: <114116.c785527945@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116#issuecomment-785527945
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `trafficserver` is a shell script that uses a lot of that "classic elegant hackery" and many assumptions about FHS distros.

It would be really cool if we ported it to NixOS.

https://github.com/apache/trafficserver/blob/564663b9b6888c8334ec8077b5583da9b192c3c2/rc/trafficserver.in#L139
