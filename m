From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Mon, 02 Oct 2023 00:19:31 +0000
Message-ID: <258345.c1742253453@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1742253453
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that sound like the behavior we want

I think so. We can use the default behaviour of RequiredForOnline = true plus setting anyInterface in the useDHCP case, and let anyInterface otherwise default to off.
