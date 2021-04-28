From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] croc: 8.6.12 -> 9.1.0 (CVE-2021-31603)
Date: Wed, 28 Apr 2021 19:45:18 +0000
Message-ID: <121070.c828730131@nixpkgs.nixlore.dev>
In-Reply-To: <121070@nixpkgs.nixlore.dev>
References: <121070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121070#issuecomment-828730131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://schollz.com/blog/croc9/ the fix will be in version 10, not 9.1.0, so what does this update really fix? 

>  After talking with RedRocket I’ve realized that better security would be to additionally authenticate the public server by generating a keypair and binding the default croc client with the public key so that the public relay (and private) can be authenticated and not just encrypted via a common passphrase. This is work in progress, soon to be released in v10 (probably next week).
