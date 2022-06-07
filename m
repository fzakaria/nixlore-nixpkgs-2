From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber service fails to start (nixos-22.05)
Date: Tue, 07 Jun 2022 05:40:11 +0000
Message-ID: <176484.c1148219481@nixpkgs.nixlore.dev>
In-Reply-To: <176484@nixpkgs.nixlore.dev>
References: <176484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176484#issuecomment-1148219481
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you need a systemwide setup? That seems to be the issue here.

My use case is: I use virtual machines that run as another user (for security), but I want them to have sound. Using `services.pipewire.systemWide = true` allows this, and it's the only (secure) solution I'm aware of.
