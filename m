From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Tue, 01 Mar 2022 10:41:48 +0000
Message-ID: <156858.c1055288260@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1055288260
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we enabled polkit when `services.xserver.enable = true;` we would cover all desktop setups that need it, right?

Once we (and upstream projects) have figured out who actually needs it, we can make it more fine-grained.

On non-GUI setups, the worst disabling polkit does is make systemd tools unable to escalate when there is insufficient privilege, right?
