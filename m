From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch-lts: 2.17.6 -> 2.17.7
Date: Sat, 04 Nov 2023 10:59:33 +0000
Message-ID: <259469.r1713744266@nixpkgs.nixlore.dev>
In-Reply-To: <259469@nixpkgs.nixlore.dev>
References: <259469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259469#pullrequestreview-1713744266
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a test failure on my x86_64 linux:
```
759: tunnel - input with matching tunnel mask        FAILED (tunnel.at:132)
```
It is not fixed in 2.17.8 (which was released in the meantime).

Edit: it does work when ofborg builds it ...
