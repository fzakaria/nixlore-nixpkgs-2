From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Tue, 19 Sep 2023 08:46:51 +0000
Message-ID: <255783.c1725080531@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-1725080531
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drain is too much for a simple reboot. HA apps should survive a node being rebooted without problem. Actually, they should survive a node explosion.

However, it would be useful to at least [cordon the node before shutdown](https://kubernetes.io/docs/concepts/architecture/nodes/#manual-node-administration).
