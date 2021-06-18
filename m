From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: enable conservative performance improvement that doesn't harm reproducibility
Date: Fri, 18 Jun 2021 13:58:32 +0000
Message-ID: <124416.c864058983@nixpkgs.nixlore.dev>
In-Reply-To: <124416@nixpkgs.nixlore.dev>
References: <124416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124416#issuecomment-864058983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ nix-build -A python37 -A python38 -A python39 -A python310
/nix/store/8hgvwjr17pn8m4965d9r130ilxdgb485-python3-3.7.10
/nix/store/hd3pnn3ykgnrkm2dc3wfg4m498xcv7lc-python3-3.8.9
/nix/store/1462shpz72qkv57xxxvii4svq0fdzh1x-python3-3.9.4
/nix/store/frz5vf2pvryp9v33hbn02ni2lagc5vsv-python3-3.10.0a5

$ nix-hash /nix/store/8hgvwjr17pn8m4965d9r130ilxdgb485-python3-3.7.10 /nix/store/hd3pnn3ykgnrkm2dc3wfg4m498xcv7lc-python3-3.8.9 /nix/store/1462shpz72qkv57xxxvii4svq0fdzh1x-python3-3.9.4 /nix/store/frz5vf2pvryp9v33hbn02ni2lagc5vsv-python3-3.10.0a5
334499c2033b665f165aa210f5115e76
c0b091771c6dc058b92e5004e594cbe9
2ccf8ab7f9521293de1e664ac0a77454
c4334e81a2e1719374d7e1c1363b828c
```

Did you merge into staging hexa?
