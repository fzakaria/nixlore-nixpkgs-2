From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: Chromium headless-shell at stable (110.0.5481.77)
Date: Mon, 27 Jan 2025 20:25:47 +0000
Message-ID: <216085.c2616817134@nixpkgs.nixlore.dev>
In-Reply-To: <216085@nixpkgs.nixlore.dev>
References: <216085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216085#issuecomment-2616817134
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I just rebased on latest master. It seemed to compile successfully but then ran into a potential LLVM bug when linking?

```

PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace.
Stack dump:
0.  Running pass 'Function Pass Manager' on module 'obj/third_party/webrtc/pc/peer_connection_factory/peer_connection_factory.o'.
1.  Running pass 'CodeGen Prepare' on function '@_ZNK6webrtc31PeerConnectionProxyWithInternalINS_23PeerConnectionInterfaceEE16GetSctpTransportEv'
...
```

Let's see if Nixpkgs CI succeeds.
