From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: SimpleX chat smp server
Date: Thu, 04 May 2023 08:15:58 +0000
Message-ID: <229843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

> SimpleXMQ is a message broker for managing message queues and sending messages over public network. It consists of SMP server, SMP client library and SMP agent that implement [SMP protocol](https://github.com/simplex-chat/simplexmq/blob/stable/protocol/simplex-messaging.md) for client-server communication and [SMP agent protocol](https://github.com/simplex-chat/simplexmq/blob/stable/protocol/agent-protocol.md) to manage duplex connections via simplex queues on multiple SMP servers.
> 
> SMP protocol is inspired by [Redis serialization protocol](https://redis.io/topics/protocol), but it is much simpler - it currently has only 10 client commands and 8 server responses.
> 
> SimpleXMQ is implemented in Haskell - it benefits from robust software transactional memory (STM) and concurrency primitives that Haskell provides.

I would like to have the SimpleX smp server packaged and available for NixOS. It is implemented in Haskell, which I am unfamiliar with, and I'm not sure how much of packaging would be waiting for Hackage updates.

Other package request: https://github.com/simplex-chat/simplexmq/issues/731

**Metadata**

* homepage URL: https://simplex.chat/
* source URL: https://github.com/simplex-chat/simplexmq
* license:  AGPL-3.0
* platforms: linux, …?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229843
