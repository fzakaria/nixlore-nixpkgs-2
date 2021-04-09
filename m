From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Fri, 09 Apr 2021 14:54:06 +0000
Message-ID: <111316.c816741058@nixpkgs.nixlore.dev>
In-Reply-To: <111316@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#issuecomment-816741058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to mention this so late, but you need to split the changes into multiple commits.

- Package: `gobpgd: init at 2.26.0`
- Module: `nixos/gobpgd: init`
- Test: `nixos/tests/gobgpd: init`
