From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certbot: init
Date: Wed, 14 Sep 2022 10:53:19 +0000
Message-ID: <190826.c1246591034@nixpkgs.nixlore.dev>
In-Reply-To: <190826@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826#issuecomment-1246591034
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be concerned about module developers and users accidentally using this module over the standard acme module. If this is to exist I think there should be a warning informing about the more standard way of doing this on nixos.

If so let's make sure we keep it extremely brief and not mention what software is used. A simple note that provisioning certificates directly through the web server of your choice and linking to `enableACME` options should be sufficient.
