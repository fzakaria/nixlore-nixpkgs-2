From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Tue, 14 Mar 2023 19:24:15 +0000
Message-ID: <207895.c1468699023@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1468699023
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.pipewire.config` is probably the wrong place to set this, see #220332. You probably want to create a drop-in file in `/etc/pipewire/pipewire.conf.d/foo.conf` instead.
