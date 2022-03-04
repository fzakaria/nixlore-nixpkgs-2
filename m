From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Fri, 04 Mar 2022 22:28:27 +0000
Message-ID: <156858.c1059577912@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1059577912
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be against gating this on the `stateVersion` as well. In that case, existing NixOS installations wouldn't benefit from it: The general rule is that one doesn't change the `stateVersion`, but in this case this would mean a lot of users miss a potential security/hardening improvement.
