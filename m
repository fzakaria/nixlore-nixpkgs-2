From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loslesscut-bin crashes at startup
Date: Sat, 11 Jun 2022 08:13:30 +0000
Message-ID: <176962.c1152879856@nixpkgs.nixlore.dev>
In-Reply-To: <176962@nixpkgs.nixlore.dev>
References: <176962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176962#issuecomment-1152879856
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma I'm working on it, but couldn't find a way to call `wrapProgram` in `extraInstallCommands`. To be exact, I don't know how to inject the dependency `makeWrapper`, a setup hook, into the `appimageTools.wrapType2` builder.

How should I do it?

Thanks a lot for your patience.
