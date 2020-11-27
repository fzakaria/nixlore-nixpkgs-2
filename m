From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nmap: 7.80 -> 7.90"
Date: Fri, 27 Nov 2020 10:33:35 +0000
Message-ID: <105129.c734766468@nixpkgs.nixlore.dev>
In-Reply-To: <105129@nixpkgs.nixlore.dev>
References: <105129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105129#issuecomment-734766468
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer if we add the new license and mark it unfree until this is clarified. If people want a free variant we could add nmap 7.80 as a separate package.

This would break all systems with nmap that don't have `nixpkgs.config.allowUnfree` enabled.
