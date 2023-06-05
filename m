From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Mon, 05 Jun 2023 07:28:26 +0000
Message-ID: <235556.c1576211944@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1576211944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable but not really a mass failure:
- [ ] `po4a` regressed in some tests on *-darwin: https://hydra.nixos.org/build/222552892
  (a few retries, also locally)
  I tried to update it, but then it wouldn't pass tests on x86_64-linux.  Review estimates 81 builds depending on this.  (no `meta.maintainers`)
