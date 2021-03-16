From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.bitstring:_4.0.1_=E2=86=92_4.1.0?=
Date: Tue, 16 Mar 2021 00:20:45 +0000
Message-ID: <116345.r612755892@nixpkgs.nixlore.dev>
In-Reply-To: <116345@nixpkgs.nixlore.dev>
References: <116345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116345#pullrequestreview-612755892
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For `ppx_bitstring` you can simply have the following as the minimum OCaml bound increased.

```nix
{
  # …

  minimumOCamlVersion = "4.08";
  doCheck = true;

  # …
}
```
