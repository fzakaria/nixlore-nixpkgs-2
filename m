From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sun, 04 Sep 2022 03:28:59 +0000
Message-ID: <189635.rc962237447@nixpkgs.nixlore.dev>
In-Reply-To: <189635.rc962233654@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.rc962233654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962237447
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/dolibarr/default.nix b/pkgs/servers/web-apps/dolibarr/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests) dolibarr; };
> +
> +  meta = with lib; {
> +    description = "A enterprise resource planning (ERP) and customer relationship manager (CRM) server";
> +    homepage = "https://dolibarr.org/";
> +    license = licenses.gpl3;

Well, they say both is fine:
> The Dolibarr software as a whole is distributed under the GNU General Public License as published by the Free Software Foundation;
either version 3 of the License, or (at your option) any later version (GPL-3+). More information: https://www.gnu.org/licenses/gpl-3.0.txt.
> A copy of this license is available in the COPYING file.

I have changed to GPL3+.
