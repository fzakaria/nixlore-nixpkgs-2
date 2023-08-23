From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 08:12:32 +0000
Message-ID: <239801.c1689492847@nixpkgs.nixlore.dev>
In-Reply-To: <239801@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#issuecomment-1689492847
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>It would also be nice to have a small test that verifies that the service can run at all</del>

Edit: Just read your initial comment. I think that while a proper test would be nice, a "can the service even run" test is probably sufficient for now. There's no custom systemd hardening that could keep the service from accessing what it needs, and any errors with reading temperature would probably either be due to misconfiguration, upstream errors or QEMU stuff.
