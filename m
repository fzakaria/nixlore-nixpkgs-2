From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsrht: 0.60.7 -> 0.61.10
Date: Sun, 11 Oct 2020 19:14:04 +0000
Message-ID: <100241.r506208298@nixpkgs.nixlore.dev>
In-Reply-To: <100241@nixpkgs.nixlore.dev>
References: <100241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100241#pullrequestreview-506208298
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also verified Go hashes.

```
git fetch upstream master
git reset --hard upstream/master # 8294af02845210169290240e6fd356f6b7ea3f11
for branch in raito-srht-todo raito-srht-git raito-srht-paste raito-srht-meta raito-srht-man raito-srht-lists raito-srht-hub raito-srht-hg raito-srht-builds; do
  git pull --no-edit https://github.com/RaitoBezarius/nixpkgs $branch
done
nix-build -A sourcehut --no-out-link

/nix/store/ksgrcv6iqmp873jbgp1mdxma6xy9sl90-python3.8-buildsrht-0.63.4
/nix/store/xq1y5b53c957fcb7gwgpm5474fiz7pjc-python3.8-dispatchsrht-0.14.9
/nix/store/x6qrvwf200vbbc9k5kyc2cjmls9igmld-python3.8-gitsrht-0.61.10
/nix/store/xy6h4s1gk9v9gssg5y3yimny1ikzcm5z-python3.8-hgsrht-0.26.19
/nix/store/wwbhbh0y6bm7dchvwk6mq5lycn7b13wp-python3.8-hubsrht-0.11.5
/nix/store/d2zjhn7l6karlcfk13j19cxpwqk55g8g-python3.8-listssrht-0.45.15
/nix/store/gr0fsjc6wi8fjpnrflw0wql8v0xygpkp-python3.8-mansrht-0.15.4
/nix/store/lkr4y0wgxlyibyxlqqm6s3piabcqy5a0-python3.8-metasrht-0.51.2
/nix/store/kh72h6wid0bhhgkrg4xk4dxnispi1b25-python3.8-pastesrht-0.11.2
/nix/store/z65l1jqvxa58zzwwa3bvglb6asj4y8cv-python3-3.8.5
/nix/store/c2s1jnry70anmswvjfb2cf72019f31rb-python3.8-todosrht-0.62.1
```

Reviewed-by: eadwu <eadwu@users.noreply.github.com>
