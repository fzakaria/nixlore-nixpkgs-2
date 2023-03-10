From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 08:18:09 +0000
Message-ID: <220407.c1463435792@nixpkgs.nixlore.dev>
In-Reply-To: <220407@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#issuecomment-1463435792
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small note, I’ve noticed that the build included a program used for internal PufferPanel testing ([templatetester](https://github.com/PufferPanel/PufferPanel/tree/v2.6.6/templatetester)), removed it in the last push.
https://github.com/NixOS/nixpkgs/blob/66a81b0db8220e1ca4e2859796bba2ee0d1a4934/pkgs/servers/pufferpanel/default.nix#L80-L83
