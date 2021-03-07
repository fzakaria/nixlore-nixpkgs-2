From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Sun, 07 Mar 2021 19:16:44 +0000
Message-ID: <109841.c792336020@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-792336020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: build of '/nix/store/75q369al977y8q8h9b1cgj6a5frn6vxn-python3.8-python3-saml-1.10.0.drv' on 'ssh://clara.r' failed: error: --- Error --- nix-daemon
builder for '/nix/store/75q369al977y8q8h9b1cgj6a5frn6vxn-python3.8-python3-saml-1.10.0.drv' failed with exit code 1; last 10 log lines:
  adding 'python3_saml-1.10.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./python3_saml-1.10.0-py3-none-any.whl
  Requirement already satisfied: xmlsec>=1.0.5 in /nix/store/gknwvwa2g06r9l2469km6yb6qva8ffvj-python3.8-xmlsec-1.3.9/lib/python3.8/site-packages (from python3-saml==1.10.0) (1.3.9)
  ERROR: Could not find a version that satisfies the requirement defusedxml==0.6.0 (from python3-saml)
  ERROR: No matching distribution found for defusedxml==0.6.0
builder for '/nix/store/75q369al977y8q8h9b1cgj6a5frn6vxn-python3.8-python3-saml-1.10.0.drv' failed with exit code 1
cannot build derivation '/nix/store/61dykksav9ih12pa0bms62a7rlyj4s9z-powerdns-admin-assets-0.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g9rpjamn7hmlcrq9fimmz2d03pvb50vf-powerdns-admin-0.2.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/g9rpjamn7hmlcrq9fimmz2d03pvb50vf-powerdns-admin-0.2.3.drv' failed
```

I think you need to relax the version requirement.
