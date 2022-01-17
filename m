From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.resolvelib: 0.5.5 -> 0.8.1
Date: Mon, 17 Jan 2022 15:00:24 +0000
Message-ID: <155380.c1014631620@nixpkgs.nixlore.dev>
In-Reply-To: <155380@nixpkgs.nixlore.dev>
References: <155380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155380#issuecomment-1014631620
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh It looks like this will not be compatible with `ansible-galaxy` per https://github.com/ansible/ansible/blob/devel/requirements.txt.

Should I go ahead an split this into two separate packages (`resolvelib-0_5` for ansible, and plain `resolvelib` for future dependents, `pdm` being the first one))
