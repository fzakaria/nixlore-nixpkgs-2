From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Tue, 22 Jun 2021 22:52:47 +0000
Message-ID: <103160.c866388610@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866388610
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` fails with:

* https://logs.nix.ci/?key=nixos/nixpkgs.103160&attempt_id=ccd5471f-9667-4950-87de-a3223fb2a8d1
* https://github.com/NixOS/nixpkgs/pull/103160/checks?check_run_id=2888059330
```
In file included from /build/source/third_party/skcms/skcms.cc:2071:
/build/source/third_party/skcms/src/Transform_inl.h:619:25: internal compiler error: in instantiate_decl, at cp/pt.c:24602
  619 |     return cast<F>(lo|hi) * (1/65535.0f);
      |                         ^
Please submit a full bug report,
```
Reported at: https://github.com/libjxl/libjxl/issues/213
