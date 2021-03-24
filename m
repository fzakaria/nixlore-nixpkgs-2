From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: DN42 root certificate
Date: Wed, 24 Mar 2021 22:41:49 +0000
Message-ID: <117530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117530
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> dn42 root certificates for *.dn42 and 172.22.0.0/15 (and probably also fd00::/8)

this would be something nice-to-have... but the important part of it is that the certificate should be automatically kept up-to-date, thus an update script should be also provided.

cc @Mic92 

**Metadata**

* packaged in AUR: https://aur.archlinux.org/packages/ca-certificates-dn42/
* homepage URL: https://dn42.dev/services/Certificate-Authority
* source URL:
  * well, this is the tricky part: the cert is hosted on two URLs:
  * DN42: https://ca.dn42/crt/root-ca.crt
  * clearnet: https://ca.dn42.us/crt/root-ca.crt
  * but the clearnet endpoint is currently down
  * mirror: https://aur.archlinux.org/ca-certificates-dn42.git
* license: `custom:RDL` ??
* platforms: probably all, but at least unix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117530
