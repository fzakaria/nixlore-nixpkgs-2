From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailman module in NixOS requires postfix even though Mailman supports other MTAs
Date: Thu, 05 Nov 2020 03:35:51 +0000
Message-ID: <102641.c722120828@nixpkgs.nixlore.dev>
In-Reply-To: <102641@nixpkgs.nixlore.dev>
References: <102641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102641#issuecomment-722120828
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like exim's configuration should be RFC42-ised first if we want to inject Mailman-related settings into Exim config, which is a requirement (Mailman requires a custom Exim router and transport).
