From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 20:45:36 +0000
Message-ID: <155839.c1017913009@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017913009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hold on, it seems to be the other way around. That line should be a `mkForce` instead, to disable boot loader stuff for containers.

I would assume VPSAdminOS wants the boot loader even for containers if they are explicitly enabling the init scripts. cc @aither64
