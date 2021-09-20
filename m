From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: ffmpeg-4.4: 2 advisories [9.8]
Date: Mon, 20 Sep 2021 13:15:28 +0000
Message-ID: <138662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138662
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code)

* [ ] [CVE-2021-38171](https://nvd.nist.gov/vuln/detail/CVE-2021-38171) CVSSv3=9.8 (nixos-21.05, nixos-unstable)
* [ ] [CVE-2021-38291](https://nvd.nist.gov/vuln/detail/CVE-2021-38291) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38171

adts_decode_extradata in libavformat/adtsenc.c in FFmpeg 4.4 does not check the init_get_bits return value, which is a necessary step because the second argument to init_get_bits can be crafted.

### CVE-2021-38291

FFmpeg version (git commit de8e6e67e7523e48bb27ac224a0b446df05e1640) suffers from a an assertion failure at src/libavutil/mathematics.c.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138662
