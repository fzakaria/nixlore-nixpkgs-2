From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: libjxl-0.5: 1 advisory [5.5]
Date: Mon, 17 Jan 2022 10:23:05 +0000
Message-ID: <155332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155332
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libjxl&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libjxl+in%3Apath&type=Code)

* [ ] [CVE-2021-45928](https://nvd.nist.gov/vuln/detail/CVE-2021-45928) CVSSv3=5.5 (nixos-21.11)

## CVE details

### CVE-2021-45928

libjxl b02d6b9, as used in libvips 8.11 through 8.11.2 and other products, has an out-of-bounds write in jxl::ModularFrameDecoder::DecodeGroup (called from jxl::FrameDecoder::ProcessACGroup and jxl::ThreadPool::RunCallState<jxl::FrameDecoder::ProcessSections).

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @nh2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155332
