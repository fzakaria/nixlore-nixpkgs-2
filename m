From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Thu, 05 Jan 2023 20:21:12 +0000
Message-ID: <199705.c1372700793@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1372700793
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. Do you plan to change the default homeMode to something like 0750?

I like it. But in a follow-up PR? Or do you feel it belongs in this one?
 
>     2. How will the gid be chosen? I believe in other distros it matches the uid if possible.

I think that's handled by this code: https://github.com/NixOS/nixpkgs/blob/62cace13fea50b41145b77b84033e8c1728a085c/nixos/modules/config/update-users-groups.pl#L48-L60

Correlating UID and GID would be nice.
