From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oracle-instantclient: 19.16.0.0.0 -> 21.9.0.0.0 (x86_64-linux), 19.3.0.0.0 -> 19.8.0.0.0 (x86_64-darwin)
Date: Fri, 07 Apr 2023 23:41:52 +0000
Message-ID: <225217.c1500724796@nixpkgs.nixlore.dev>
In-Reply-To: <225217@nixpkgs.nixlore.dev>
References: <225217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225217#issuecomment-1500724796
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the nix-review command above:

Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/taylord/.cache/nixpkgs-review/rev-da787e098958ba15700fa96c24d2ab84f753f00f-2/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
14 packages updated:
odpic oracle-instantclient (19.16.0.0.0 → 21.9.0.0.0) perl5.34.1-DBD-Oracle perl5.36.0-DBD-Oracle php-oci8 php-oci8 php-oci8 php-pdo_oci php-pdo_oci php-pdo_oci python3.10-cx_Oracle python3.10-patator python3.11-cx_Oracle python3.11-patator

$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/taylord/.cache/nixpkgs-review/rev-da787e098958ba15700fa96c24d2ab84f753f00f-2/build.nix
14 packages built:
odpic oracle-instantclient perl534Packages.DBDOracle perl536Packages.DBDOracle php80Extensions.oci8 php80Extensions.pdo_oci php81Extensions.oci8 php81Extensions.pdo_oci php82Extensions.oci8 php82Extensions.pdo_oci python310Packages.cx_oracle python310Packages.patator python311Packages.cx_oracle python311Packages.patator

It looks like it works.
