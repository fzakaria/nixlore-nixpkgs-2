From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add pipewire support
Date: Wed, 20 Oct 2021 11:07:13 +0000
Message-ID: <142316.c947560929@nixpkgs.nixlore.dev>
In-Reply-To: <142316@nixpkgs.nixlore.dev>
References: <142316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142316#issuecomment-947560929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm why is it a required package? has the audio stack migrated to pipewire exclusively?

Because this is how it is done right now on NixOS because otherwise you would need to rebuild large parts of the packages if you switch from pulseaudio to pipewire. Also pulseaudio and wayland is enabled by default for all packages to reduce the rebuild amount.
