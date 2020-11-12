From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 08:22:13 +0000
Message-ID: <98176.c725920270@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-725920270
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey sorry spaced out on this. I just tested with the `ffmepg` command in a systemd unit with the security options enabled and I'm getting weird results. It seems to fail with the same error regardless of the security options?

The unit and error output are here: https://gist.github.com/xwvvvvwx/17c45ce3c43d64c53eeeecaea8113c6a

What's weird is that if I comment out all the security options and run `systemctl daemon-reload && systemctl restart ffmpeg.service` I get the same error in the logs?
