From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Sun, 04 Dec 2022 17:14:36 +0000
Message-ID: <203621.c1336470436@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1336470436
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I get your point. However, your proposed change, would prevent the use of any other username for the service, other than `gollum` or the own Linux user. But, I don't care. If you think that is not needed, I am ok with that
> 
> Anyway, thanks for your assistance and taking your time :)

Non-standard users are still possible, as long as the operator creates them himself rather than relying on the module doing everything, this is on purpose.

Thank you for the change!
