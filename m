From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Wed, 06 Oct 2021 10:07:42 +0000
Message-ID: <140743.c935896309@nixpkgs.nixlore.dev>
In-Reply-To: <140743@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#issuecomment-935896309
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. This is a nice addition :) however I'm almost certain there was a reason I never used --renew-hook when I wrote the module... But I can't remember it now at all. In any case, why not add the systemctl calls to the postRun script? We already have some robust logic for detecting a change in the certificate and running some commands. I just feel renew hook duplicates this logic.
