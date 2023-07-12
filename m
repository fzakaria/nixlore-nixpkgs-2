From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: init at 4.2.6
Date: Wed, 12 Jul 2023 00:31:40 +0000
Message-ID: <210565.c1631680772@nixpkgs.nixlore.dev>
In-Reply-To: <210565@nixpkgs.nixlore.dev>
References: <210565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210565#issuecomment-1631680772
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please avoid using poetry2nix in Nixpkgs. Doing so means adding an unnecessarily high number of lines of code to the repo and that we are dependent on upstream for security updates for any of this package's dependencies.
cc @mweinelt @SuperSandro2000
