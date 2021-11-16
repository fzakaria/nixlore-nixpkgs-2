From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] publicsuffix-list: 2019-05-24 -> 2021-09-03
Date: Tue, 16 Nov 2021 15:10:56 +0000
Message-ID: <136680.c970367938@nixpkgs.nixlore.dev>
In-Reply-To: <136680@nixpkgs.nixlore.dev>
References: <136680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136680#issuecomment-970367938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old https://github.com/publicsuffix/list/blob/a1db0e898956e126de65be1a5e977fbbbbeebe33/public_suffix_list.dat#L12480-L12483 :
```
// Platform.sh : https://platform.sh
// Submitted by Nikola Kotur <nikola@platform.sh>
*.platform.sh
*.platformsh.site
```
Now:
```
// Platform.sh : https://platform.sh
// Submitted by Nikola Kotur <nikola@platform.sh>
bc.platform.sh
ent.platform.sh
eu.platform.sh
us.platform.sh
*.platformsh.site
*.tst.site
```
I would patch the like ``*.platform.sh`` -> ``*.platformsh.site``.
