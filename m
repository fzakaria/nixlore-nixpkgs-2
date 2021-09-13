From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74: 7.4.21 -> 7.4.23
Date: Mon, 13 Sep 2021 08:31:41 +0000
Message-ID: <137616.c917963586@nixpkgs.nixlore.dev>
In-Reply-To: <137616@nixpkgs.nixlore.dev>
References: <137616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137616#issuecomment-917963586
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those commands are returning: 09spg854w25vigx4x4bg47xr7md59d36k75ych52x0sgdvz99q6i which is different from what I have in this PR. How is this possible? How did I successfully built php 7.4.23 with a different sha256?

As @bobby285271 has correctly pointed out, these are different representations. You can actually verify this for yourself like this:

```
λ ma27 [~] → nix hash to-base32 sha256:d1e094fe6e4f832e0a64be9c69464ba5d593fb216f914efa8bbb084e0a7a5727
09spg854w25vigx4x4bg47xr7md59d36k75ych52x0sgdvz99q6i

λ ma27 [~] → nix hash to-base16 sha256:09spg854w25vigx4x4bg47xr7md59d36k75ych52x0sgdvz99q6i
d1e094fe6e4f832e0a64be9c69464ba5d593fb216f914efa8bbb084e0a7a5727
```
