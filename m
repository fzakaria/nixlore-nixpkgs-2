From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Wed, 16 Dec 2020 12:58:49 +0000
Message-ID: <107017.c746250901@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-746250901
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, interesting, maybe? Still rebuilding my system, removing customisation in steps, but I also did this in the mean time, same as before.

```
$ nix-build . -A amdvlk --check
[...]
error: --- Error -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
derivation '/nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv' may not be deterministic: output '/nix/store/xy50lg6s6bpjma9lviv9m885ip0ywd01-amdvlk-2020.Q4.6' differs
```

No ICE this time though...
