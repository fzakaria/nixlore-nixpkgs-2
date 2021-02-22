From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 22 Feb 2021 06:43:31 +0000
Message-ID: <112322.c783131088@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-783131088
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also a secondary thought @mohe2015 to use this as a ssh CA correctly would we want a secondary step ca service to deal with authenticating to the CA and configuring host ssh certs and the like? Think it'd be an obvious pairing to go with this.

I've rather boringly been managing it somewhat by hand for now.
