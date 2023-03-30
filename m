From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Thu, 30 Mar 2023 07:09:57 +0000
Message-ID: <222916.c1489805497@nixpkgs.nixlore.dev>
In-Reply-To: <222916@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#issuecomment-1489805497
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed:

```
You have some deprecated options in the global section:                                        
    'use_libevent' -- instead, use 'network_backend = "event"' 
```

Current workaround to not see the warning:

```lua
use_libevent = nil
network_backend = "event"
```
