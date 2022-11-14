From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topicctl: 1.6.1 -> 1.7.0
Date: Mon, 14 Nov 2022 11:35:08 +0000
Message-ID: <200975.r1178913490@nixpkgs.nixlore.dev>
In-Reply-To: <200975@nixpkgs.nixlore.dev>
References: <200975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200975#pullrequestreview-1178913490
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested binær against 2.x and 3.x kafka cluster - running well. 

```
 nix run nixpkgs#nixpkgs-review pr 200975
...
[nix-shell:~/.cache/nixpkgs-review/pr-200975]$ ./results/topicctl/bin/topicctl --broker-addr=xxx get brokers
[2022-11-14 12:29:03]  INFO Brokers:
-------+-------------------+------+--------+-----------------------
   ID  |       HOST        | PORT |  RACK  |      TIMESTAMP        
-------+-------------------+------+--------+-----------------------
  1001 | xxx | 9092 | kube-xxx | 0001-01-01T00:00:00Z  
...
```


```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
