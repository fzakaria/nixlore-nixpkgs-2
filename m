From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/collectd: put extraconfig before plugins
Date: Mon, 21 Feb 2022 13:15:25 +0000
Message-ID: <161075.c1046868289@nixpkgs.nixlore.dev>
In-Reply-To: <161075@nixpkgs.nixlore.dev>
References: <161075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161075#issuecomment-1046868289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if my comment is relevant here (I'm not familiar with this software) but you might consider taking a look at how `extraConfig` is handled in our SSH module. The module allows you to call `mkBefore` and `mkAfter` if you need config to go in specific order.

If this comment is not relevant please ignore and accept my apologies for the noise 😆
