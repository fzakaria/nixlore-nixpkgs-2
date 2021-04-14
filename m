From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Wed, 14 Apr 2021 20:09:24 +0000
Message-ID: <117928.c819799633@nixpkgs.nixlore.dev>
In-Reply-To: <117928@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#issuecomment-819799633
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @grahamc I'm curious about what do you think: leaving default driver package empty and notify the user that they have to specify the package manually makes more sense in this case?

Yeah, I think a good choice would be to put the goodix package as an example value. In case a new driver comes along, we won't need to break existing users: they'll already have specified the driver they intend.
