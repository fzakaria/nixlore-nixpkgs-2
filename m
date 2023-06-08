From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper service does not start
Date: Thu, 08 Jun 2023 00:49:05 +0000
Message-ID: <236441.c1581717096@nixpkgs.nixlore.dev>
In-Reply-To: <236441@nixpkgs.nixlore.dev>
References: <236441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236441#issuecomment-1581717096
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.input-remapper.enable = true;` should be all you need in your nixos config, adhoc installation without the module isn't expected to work.

In general if a service has a nixos module that's the supported way to use it.
