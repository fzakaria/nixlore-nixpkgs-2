From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lklWithFirewall: init
Date: Fri, 30 Sep 2022 11:26:41 +0000
Message-ID: <192190.c1263452942@nixpkgs.nixlore.dev>
In-Reply-To: <192190@nixpkgs.nixlore.dev>
References: <192190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192190#issuecomment-1263452942
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [here](https://git.sr.ht/~digital/digital-nixfiles/commit/45f85fc45d37065c2926371231919ca55ad45532) for a usage example

Basically:

```
${lklWithFirewall.out}/bin/lkl-hijack.sh ${pkgs.nftables}/bin/nft --check --file $rulesetPath
```
