From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Fri, 03 Jun 2022 03:45:02 +0000
Message-ID: <176025.c1145555191@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1145555191
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At no point does this produce an error if you make a typo in the `settings` attribute set. It will generate a config that will be loaded by `mautrix-whatsapp`, but just with your typo-d setting missing. I don't know if there's a good way to solve this, but I thought I would point it out as an issue. Especially if `mautrix-whatsapp` config file gets an API change. (e.g. `relaybot` becoming `bridge.relay`) Nothing will error it will just stop working as expected.
