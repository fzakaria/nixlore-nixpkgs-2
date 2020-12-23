From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Wed, 23 Dec 2020 13:47:27 +0000
Message-ID: <107395.c750307582@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-750307582
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build still succeeds on darwin

```
strip is /nix/store/i1mccwrczhhacpk0jn58wmixqiqh1vkb-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/qij59k6ccvv1liagvwwp1fb7d14vbdc3-apecs-physics-gloss-0.1.0.0-doc
/nix/store/yafv97h26d1iig2m6cqx4a96sijdxx6a-apecs-physics-0.4.4
/nix/store/lc80b4n4zlblganrplmpn1mrr17kwgv7-apecs-gloss-0.2.4
/nix/store/yhc0axljjmvwk5jcnprck1xvkhdzd2zg-apecs-physics-gloss-0.1.0.0
```
