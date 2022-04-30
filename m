From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/*qemu*: Add systemd initrd support
Date: Sat, 30 Apr 2022 20:16:49 +0000
Message-ID: <171045.r958517151@nixpkgs.nixlore.dev>
In-Reply-To: <171045@nixpkgs.nixlore.dev>
References: <171045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171045#pullrequestreview-958517151
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

It's a bit scary to add the `clock=acpi_pm` to kernelParams, but let's try it out and if it explodes we can remove just that.

Reviewed-by: lovesegfault <lovesegfault@users.noreply.github.com>
