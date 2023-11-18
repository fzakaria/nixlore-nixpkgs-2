From: "winston0410" <winston0410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Sat, 18 Nov 2023 11:02:19 +0000
Message-ID: <229542.c1817477128@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1817477128
X-GitHub-Login: winston0410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the imperative commands shown in the [manual](https://nixos.org/manual/nixpkgs/stable/#sec-darwin-builder) are not an alternative to the declarative configuration, but required to bootstrap them

@Samuel-Martineau I have encountered this issue, and I guess I can learn from your answer. What do you mean by bootstrap them? I tried to use your config, and run:
```sh
nix run nix-darwin -- --flake .#machine1 switch
```
But still it does not work, showing this error mesage:

```sh
error: a 'aarch64-linux' with features {} is required to build '/nix/store/7177gzz2sxb0n7xzrx0rndzi776l0a3d-X-Restart-Triggers.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
