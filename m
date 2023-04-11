From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_24: 1.24.10+k3s1 -> 1.24.12+k3s1
Date: Tue, 11 Apr 2023 10:39:21 +0000
Message-ID: <225562.c1503089653@nixpkgs.nixlore.dev>
In-Reply-To: <225562@nixpkgs.nixlore.dev>
References: <225562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225562#issuecomment-1503089653
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to build it by following [these instructions](https://stackoverflow.com/a/72935939/1468388).

I get these failure logs too: [error.log](https://github.com/NixOS/nixpkgs/files/11199428/error.log)

The important part seems to be indeed:

    Waiting for containerd startup: rpc error: code = Unimplemented desc = unknown service runtime.v1.RuntimeService

Any clues on what's happening here? 🤔 

BTW why the bot failed the builds, but still left the CI as ✅ ? 👀
