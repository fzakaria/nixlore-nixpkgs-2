From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 12 Dec 2020 12:32:53 +0000
Message-ID: <104810.c743749286@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743749286
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to NetworkManager, I see this in the logs:
```
NetworkManager[753]: <warn>  [1607775590.5802] device (wlp3s0): no secrets: No agents were available for this request.
```
I guess NetworkManager is supposed to get the secrets from KWallet, somehow? Or maybe from NetworkManagerQt, I notice there is something called an "agent" there. I guess for now I'll keep digging aimlessly through the source code of NetworkManagerQt and plasma-nm.
