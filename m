From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: 0.7.2 -> 0.7.4
Date: Fri, 23 Dec 2022 17:02:41 +0000
Message-ID: <203754.c1364117759@nixpkgs.nixlore.dev>
In-Reply-To: <203754@nixpkgs.nixlore.dev>
References: <203754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203754#issuecomment-1364117759
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for noticing, but as a fix, I have rather just placed `wlroots` into `propagatedBuildInputs` of `wayfire` itself. This way, packages that depend on it get the correct (potentially overridden) version of it.

Also, since then wayfire 0.7.5 has been released, let me address that as well.
