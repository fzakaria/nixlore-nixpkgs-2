From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpdPackages: drop mod_evasive, use recurseIntoAttrs for apacheHttpdPackages
Date: Mon, 22 Mar 2021 21:49:42 +0000
Message-ID: <117269.c804418853@nixpkgs.nixlore.dev>
In-Reply-To: <117269@nixpkgs.nixlore.dev>
References: <117269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117269#issuecomment-804418853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117269` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- apacheHttpdPackages.mod_python: log was empty
- (apacheHttpdPackages_2_4.mod_python): log was empty
- apacheHttpdPackages.php: log was empty
- (apacheHttpdPackages_2_4.php): log was empty

12 packages built:

- apacheHttpdPackages.apacheHttpd (apacheHttpdPackages_2_4.apacheHttpd)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- perl530Packages.libapreq2
- perl532Packages.libapreq2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apacheHttpdPackages.apacheHttpd:

warning: EvalError
Cannot evaluate attribute ‘apacheHttpdPackages.apacheHttpd’ in ‘/nix/store/37m29yhgyh3jdsvyz0a13x4hvhmb435y-nixpkgs’.
