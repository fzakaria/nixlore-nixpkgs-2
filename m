From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gusb: remove systemd build input
Date: Sat, 28 Jan 2023 07:41:07 +0000
Message-ID: <212784.r1273841264@nixpkgs.nixlore.dev>
In-Reply-To: <212784@nixpkgs.nixlore.dev>
References: <212784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212784#pullrequestreview-1273841264
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> systemd has not been a direct dependency of libgusb

Technically `systemd` never was; only `udev`.  But yes, even the `udev` dependency was removed in that commit.

Reviewed-by: ghost <ghost@users.noreply.github.com>
