From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: flatbuffers: fix compilation errors by upgrading to latest master
Date: Wed, 06 Jan 2021 01:21:31 +0000
Message-ID: <108502.c755014747@nixpkgs.nixlore.dev>
In-Reply-To: <108502@nixpkgs.nixlore.dev>
References: <108502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108502#issuecomment-755014747
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be instead adding
```nix
patches = [
  (fetchpatch {
    url = "https://github.com/google/flatbuffers/commit/988164f6e1675bbea9c852e2d6001baf4d1fcf59.diff";
    sha256 = "08mmhf10schbcy82mn15srih47pf3pnkpbh92dyl8vhia8l0i0g5";
  })
];
