From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_kubernetes-helmPlugins.helm-secrets_4.2.2_?= =?utf-8?q?=E2=86=92_4.4.2?=
Date: Thu, 30 Mar 2023 23:03:03 +0000
Message-ID: <223980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223980
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: kubernetes-helmPlugins.helm-secrets
- Latest released version: 4.4.2

- Current version on the unstable channel: 4.2.2
- Current version on the stable/release channel: not found

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@yurrriq

Tested update to https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix#L3-L12:
```nix
stdenv.mkDerivation rec {
  pname = "helm-secrets";
  version = "4.4.2";

  src = fetchFromGitHub {
    owner = "jkroepke";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-GpPgjRqzH4fcnaHs9SWfdaCZimwBleXnxQLjqy8SArs=";
  };
...
}
```
-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223980
