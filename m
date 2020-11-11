From: "dmanam" <dmanam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/config/pulseaudio: add support for custom ALSA paths and profiles
Date: Wed, 11 Nov 2020 18:40:01 +0000
Message-ID: <102691.c725592683@nixpkgs.nixlore.dev>
In-Reply-To: <102691@nixpkgs.nixlore.dev>
References: <102691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102691#issuecomment-725592683
X-GitHub-Login: dmanam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some chance of this getting merged? If modifying the pulseaudio package globally is undesirable, it can be changed to just use the patched version in the service, since the changed code is only called in the server itself anyways.
