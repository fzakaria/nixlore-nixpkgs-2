From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Mon, 10 Jul 2023 08:48:58 +0000
Message-ID: <233991.c1628520575@nixpkgs.nixlore.dev>
In-Reply-To: <233991@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#issuecomment-1628520575
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some changes to move dependencies from the module into the package, so that php version, pkgs.net-snmp etc. are all transparent to the module and if librenms gets updated to a new php version this will no longer require a module change.
