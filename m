From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluxus: version `GLIBCXX_3.4.29' not found at runtime
Date: Tue, 13 Sep 2022 21:39:36 +0000
Message-ID: <190984.c1245980403@nixpkgs.nixlore.dev>
In-Reply-To: <190984@nixpkgs.nixlore.dev>
References: <190984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190984#issuecomment-1245980403
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
❯ ldd result/bin/fluxus | rg libstdc
	libstdc++.so.6 => /nix/store/vsr5bj4kjibf76dhafxqz3c3xsx6gnpg-gcc-10.3.0-lib/lib/libstdc++.so.6 (0x00007ff765491000)
❯ ldd /run/opengl-driver/lib/dri/swrast_dri.so | rg libstdc
	libstdc++.so.6 => /nix/store/pnqyyr621w93zqb550q5889b1ri1qah5-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007fd0b1c11000)
```
