From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Is it possible to sign packages with cosign?
Date: Mon, 13 Mar 2023 18:02:38 +0000
Message-ID: <221031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221031
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[cosign](https://github.com/sigstore/cosign) is a new standard to sign container images, blobs, etc. It supports keyful which requires a private key to manage and keyless approach which does not require any keys to manage to sign things. Since signing software provides a strong guarantee that the software has not been tampered with, so, I just thought that signing packages in NixOS would be a great addition to have from such a perspective.

WDYT?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221031
