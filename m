From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Mon, 27 Nov 2023 10:52:55 +0000
Message-ID: <253147.c1827598493@nixpkgs.nixlore.dev>
In-Reply-To: <253147@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#issuecomment-1827598493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A `ForwardX11` in `extraConfig` that cannot easily be removed?

I have it in my user config and it can't be anywhere in the system wide config because then I can't set it based on host.



> should change to use generic `settings` like `services.openssh` does.

Then it should also support setting settings to null to remove them completely.
