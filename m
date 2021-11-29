From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: civetweb-1.14: 1 advisory [9.8]
Date: Mon, 29 Nov 2021 14:35:36 +0000
Message-ID: <147864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147864
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=civetweb&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=civetweb+in%3Apath&type=Code)

* [ ] [CVE-2020-27304](https://nvd.nist.gov/vuln/detail/CVE-2020-27304) CVSSv3=9.8 (nixos-21.05)

## CVE details

### CVE-2020-27304

The CivetWeb web library does not validate uploaded filepaths when running on an OS other than Windows, when using the built-in HTTP form-based file upload mechanism, via the mg_handle_form_request API. Web applications that use the file upload form handler, and use parts of the user-controlled filename in the output path, are susceptible to directory traversal

-----
Scanned versions: nixos-21.05: 4f37689c8a2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147864
