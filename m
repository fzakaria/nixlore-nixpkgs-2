From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Stop disabling yama by default
Date: Sat, 07 Oct 2023 06:55:02 +0000
Message-ID: <256159.c1751626947@nixpkgs.nixlore.dev>
In-Reply-To: <256159@nixpkgs.nixlore.dev>
References: <256159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256159#issuecomment-1751626947
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better if the title was something like "stop disabling yama by default". This change does not explicitly enable anything, it just stops overriding the upstream default. That said, I think it's a good change (there's a reason why this is the upstream default, and I've always set it to 1 when the distro disabled it).
