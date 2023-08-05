From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Sat, 05 Aug 2023 12:51:51 +0000
Message-ID: <246055.c1666497815@nixpkgs.nixlore.dev>
In-Reply-To: <246055@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#issuecomment-1666497815
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but as I would set `NB_ADMIN_URL` for example in settings I thought it was logical to also set them here

The official [documentation](https://docs.netbird.io/how-to/installation#running-net-bird-with-a-setup-key) suggests that it should be passed to the `netbird up` command:

> Alternatively, if you are hosting your own Management Service provide --management-url property pointing to your Management Service

I thing it's better to just do that and provide examples in the documentation of your management module.
