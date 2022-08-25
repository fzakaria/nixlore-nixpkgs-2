From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Harden systemd serivce
Date: Thu, 25 Aug 2022 11:59:54 +0000
Message-ID: <188174.c1227163367@nixpkgs.nixlore.dev>
In-Reply-To: <188174@nixpkgs.nixlore.dev>
References: <188174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188174#issuecomment-1227163367
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream [doesn't use any hardenings at all](https://github.com/matrix-org/synapse/blob/develop/contrib/systemd/matrix-synapse.service), so upstreaming this would be a good idea.

> If more testers are needed, I can deploy this to my own synapse this afternoon.

I have been using these settings for around two months on two synapse instances, but more testers are always appreciated! :) 

EDIT: Hardening options were [in an override file](https://github.com/matrix-org/synapse/blob/develop/contrib/systemd/override-hardened.conf), which I have overlooked.
