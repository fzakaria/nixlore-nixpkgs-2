From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: minio-2021-10-27T16-29-42Z: 1 advisory [8.8]
Date: Mon, 17 Jan 2022 10:23:14 +0000
Message-ID: <155336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155336
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=minio&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=minio+in%3Apath&type=Code)

* [ ] [CVE-2021-43858](https://nvd.nist.gov/vuln/detail/CVE-2021-43858) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2021-43858

MinIO is a Kubernetes native application for cloud storage. Prior to version `RELEASE.2021-12-27T07-23-18Z`, a malicious client can hand-craft an HTTP API call that allows for updating policy for a user and gaining higher privileges. The patch in version `RELEASE.2021-12-27T07-23-18Z` changes the accepted request body type and removes the ability to apply policy changes through this API. There is a workaround for this vulnerability: Changing passwords can be disabled by adding an explicit `Deny` rule to disable the API for users.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @bachp
Cc @edolstra
Cc @kalbasit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155336
