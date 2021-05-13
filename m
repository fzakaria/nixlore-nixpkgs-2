From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Thu, 13 May 2021 18:48:48 +0000
Message-ID: <122605.c840759565@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-840759565
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's merge this for NixOS 21.05. Having `/etc/sway/config.d/*` in the default configuration seems like an important "fix" and the current `nixos.conf` for Sway should make it much easier to use GPG and screen sharing (both still require additional configuration but that isn't Sway specific / affects all other compositors). The implementation can still be changed in the future.
