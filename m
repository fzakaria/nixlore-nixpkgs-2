From: "b123400" <b123400@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/akkoma: Unable to enable both akkoma and pleroma
Date: Thu, 23 Jan 2025 08:55:25 +0000
Message-ID: <208027.c2609203943@nixpkgs.nixlore.dev>
In-Reply-To: <208027@nixpkgs.nixlore.dev>
References: <208027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208027#issuecomment-2609203943
X-GitHub-Login: b123400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run 2 pleroma instances on my server and setting the `RELEASE_NODE` made it works.

Maybe you need something like this?

```
RELEASE_NAME = "akkoma"
RELEASE_NODE = "akkoma@127.0.0.1"
```
