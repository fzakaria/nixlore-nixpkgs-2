From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 30 Oct 2024 13:42:30 +0000
Message-ID: <230623.c2447204990@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2447204990
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to change the location of the run directory by changing DIR defined

Yeah so I tried to mitigate this here https://github.com/V3ntus/wazuh.nix/blob/6ac0c0d61991301f76239a0538d20c3f4c9bb2c2/pkgs/wazuh-agent.nix#L288-L289
Although it seems that the working directory differs between the bash script and the wazuh-modulesd binary. I'm not too confident in that conclusion though, maybe there's a better explanation.

> I would still suggest having wazuh as a systemd target and have the multiple daemons as Parts0f the target.

Definitely agree, was not aware this was possible!
