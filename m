From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loslesscut-bin crashes at startup
Date: Thu, 09 Jun 2022 14:10:24 +0000
Message-ID: <176962.c1151170396@nixpkgs.nixlore.dev>
In-Reply-To: <176962@nixpkgs.nixlore.dev>
References: <176962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176962#issuecomment-1151170396
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma Thank you for reminding!

After a quick test, `losslesscut-bin` 3.43.0 does run out-of-the-box on my machine

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/store/3g25cg20m43hvsy17d7nz0jxwk79a77w-source`
```

Does it crash because the user namespaces is unavailable?

Does the same problem happen to `caprine`, it is another electron app packaged the same way. Does it happen to `chromium` itself?
