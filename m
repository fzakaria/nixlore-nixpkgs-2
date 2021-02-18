From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 18 Feb 2021 01:29:12 +0000
Message-ID: <112095.c780971511@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-780971511
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And then personally, I usually rebuild my system pointing at it
> 
> ```
> git checkout staging-next
> nixos-rebuild -I nixpkgs=$PWD build
> ```

Rebuilt my system with 79b7a67b55ee7f22a796720643ec8b1b65b2f8ed. No issues noticed. (required a reboot for Nvidia)
