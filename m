From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Wed, 29 Nov 2023 08:18:33 +0000
Message-ID: <254992.c1831419549@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1831419549
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw during the test that there is this message just before the failure : 
```bash
machine # [08:15:04.583648] [bjnp] create_broadcast_socket: ERROR - bind socket to local address failed - Cannot assign requested address
````
Could it be because of that, that the `scanimage -L` does not show the ADS-1200 ?
