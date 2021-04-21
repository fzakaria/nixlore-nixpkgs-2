From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Wed, 21 Apr 2021 05:54:37 +0000
Message-ID: <119914.c823797244@nixpkgs.nixlore.dev>
In-Reply-To: <119914@nixpkgs.nixlore.dev>
References: <119914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914#issuecomment-823797244
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yea that's the kind of tests i was looking for, switch-test.nix in particular
i'm not having luck recreating the error, but it seems very unlikely that this module would regress to it
and i mostly want to do it just to satisfy my curiosity

i'm ok with this being merged
though i'm not seeing any evidence creating the group had any effect on the daemon
(the group of /var/lib/vnstat/vnstat.db remains "nogroup", the /etc/passwd entry remains `vnstatd:x:999:65534`)
