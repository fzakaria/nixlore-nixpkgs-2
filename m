From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Sat, 03 Jun 2023 11:47:29 +0000
Message-ID: <165188.c1574888038@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1574888038
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have saved Xorg logs from EndeavorOS and NixOS, compared them and they seem pretty equivalent. I've also copied the Xorg configs from EndevourOS verbatim except for additional module paths and I'm still exhibiting this failure. Only difference I can see in the logs is a missing line at the end, so I suspect the failure happened here.

```
[   302.893] (II) modeset(0): Allocate new frame buffer 1920x2280 stride
```
