From: "lxea" <lxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.23 -> 2.0.27
Date: Mon, 01 Feb 2021 09:11:26 +0000
Message-ID: <111465.c770701187@nixpkgs.nixlore.dev>
In-Reply-To: <111465@nixpkgs.nixlore.dev>
References: <111465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111465#issuecomment-770701187
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me - I wonder if there is a way to get the client tests running within the sandbox environment, presumably they only require loopback network access?

Unfortunately it seems to require external network connections -- it connects to httpbin https://github.com/miniflux/v2/blob/2cf9bde1af259bd3a2a82471ea5885853e367f53/http/client/client_test.go#L12
