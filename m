From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapserver: update module to work with snapcast 0.20
Date: Tue, 28 Jul 2020 12:50:42 +0000
Message-ID: <94071.c665020167@nixpkgs.nixlore.dev>
In-Reply-To: <94071@nixpkgs.nixlore.dev>
References: <94071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94071#issuecomment-665020167
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I'm always gettingthe renamed trace, even though I'm not using the `controlPort` variable any more. This is also visible in the tests.

```
trace: Obsolete option `services.snapserver.controlPort' is used. It was renamed to `services.snapserver.tcp.port'.
```
