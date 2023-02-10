From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `dhclient` breaks cloud-init's network-config.
Date: Fri, 10 Feb 2023 10:27:35 +0000
Message-ID: <215571.c1425581163@nixpkgs.nixlore.dev>
In-Reply-To: <215571@nixpkgs.nixlore.dev>
References: <215571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215571#issuecomment-1425581163
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you take a look at Fedora and other distros? It's often helpful to see if they have patches we can reuse or what direction they are taking. I haven't looked at the problem in detail but it seems like the simplest solution here would be to patch the python code to use another DHCP client instead. It would be good if they could use networkd directly.
