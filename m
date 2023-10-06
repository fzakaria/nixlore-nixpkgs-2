From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Stop disabling yama by default
Date: Fri, 06 Oct 2023 23:07:36 +0000
Message-ID: <256159.r1662894557@nixpkgs.nixlore.dev>
In-Reply-To: <256159@nixpkgs.nixlore.dev>
References: <256159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256159#pullrequestreview-1662894557
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`yama.ptrace_scope=1` is very much the default state for every Linux distro these days. I don't see any reason why we should be deviating here, especially given the security drawbacks.

But ofc I say that as a user of the hardened profile which has had this enabled for years now :-)

Reviewed-by: delroth <delroth@users.noreply.github.com>
