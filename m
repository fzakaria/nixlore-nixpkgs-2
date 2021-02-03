From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Wed, 03 Feb 2021 03:19:45 +0000
Message-ID: <110615.c772189572@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-772189572
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a session manager is a separate program that can be executed at pipewire startup. pipewire-media-session is part of pipewire, so it is configured like this. wireplumber for instance has configuration files that live in /etc/wireplumber, so no need to worry about that at all.
