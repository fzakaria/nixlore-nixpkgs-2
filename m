From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS does not work with Raspberri Pi as k3s agent
Date: Wed, 01 Jun 2022 01:00:29 +0000
Message-ID: <175513.c1142933774@nixpkgs.nixlore.dev>
In-Reply-To: <175513@nixpkgs.nixlore.dev>
References: <175513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175513#issuecomment-1142933774
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for getting back to me so quickly. 

I tried both of the suggestions you made and neither of them worked. Running without a firewall and running the busybox test with your configuration resulted in the same output, although I'm not sure If I should be running any additional commands other than `nixos-rebuild switch` in between changes.

I had a look at:
https://github.com/TUM-DSE/doctor-cluster-config/blob/master/modules/k3s/k3s-reset-node
but I'm not sure if it's necessary to run that after any configuration change.
