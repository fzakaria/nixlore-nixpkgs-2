From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] jami-*: backport pjsip CVE fix for jami
Date: Wed, 09 Nov 2022 09:50:01 +0000
Message-ID: <199833.c1308488751@nixpkgs.nixlore.dev>
In-Reply-To: <199833@nixpkgs.nixlore.dev>
References: <199833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199833#issuecomment-1308488751
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't build
```
       > applying patch /nix/store/2nxcpzsjd878p9r0hcdch2ph849hshci-CVE-2022-39269.patch
       > patching file pjmedia/src/pjmedia/transport_srtp.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
```
