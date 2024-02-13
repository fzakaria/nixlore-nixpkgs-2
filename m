From: "ReneHollander" <ReneHollander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Tue, 13 Feb 2024 20:55:43 +0000
Message-ID: <229318.c1942489758@nixpkgs.nixlore.dev>
In-Reply-To: <229318@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#issuecomment-1942489758
X-GitHub-Login: ReneHollander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also recently updated a machine and suddenly a service was complaining about unable to unlock during activation. This was also a left over encrypted dataset.

I didn't investigate further and deleted the dataset, iirc before rebooting (so might have dodged a bullet there). There might be another recent change that caused this behavior change here...

Changing the default might be fine. A further improvement could be a nob per dataset to change the timeout behavior.
