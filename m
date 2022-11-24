From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include upstream udev rules
Date: Thu, 24 Nov 2022 22:07:36 +0000
Message-ID: <198823.c1326862840@nixpkgs.nixlore.dev>
In-Reply-To: <198823@nixpkgs.nixlore.dev>
References: <198823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198823#issuecomment-1326862840
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `reload-systemd-vconsole-setup` service might be interfering with the tests since it is pulled by `multi-user.target`.
