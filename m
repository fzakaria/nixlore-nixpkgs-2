From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Mon, 04 Apr 2022 14:59:35 +0000
Message-ID: <167064.c1087665850@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#issuecomment-1087665850
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there other benefits to this hard-coding than facilitating forwardPorts?

```
  If you override this option, be advised to keep
  ''${QEMU_NET_OPTS:+,$QEMU_NET_OPTS} (as seen in the example)
  to keep the default runtime behaviour.
```
