From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: Harden systemd serivce
Date: Fri, 26 Aug 2022 19:28:28 +0000
Message-ID: <188174.c1228841662@nixpkgs.nixlore.dev>
In-Reply-To: <188174@nixpkgs.nixlore.dev>
References: <188174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188174#issuecomment-1228841662
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be cool if you could patch these against upstream as well

Just noticed, the hardenings were [in an override file](https://github.com/matrix-org/synapse/blob/develop/contrib/systemd/override-hardened.conf).
