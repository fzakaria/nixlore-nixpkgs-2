From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos/stunnel]: Add globalConfig and switch to freeform for servers/clients
Date: Wed, 21 Jul 2021 17:56:44 +0000
Message-ID: <130964.c884379420@nixpkgs.nixlore.dev>
In-Reply-To: <130964@nixpkgs.nixlore.dev>
References: <130964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130964#issuecomment-884379420
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also decided to make a minor change to keep the default debug level to `notice` from `info` to reduce the noise in case of short lived but frequent client connections.
