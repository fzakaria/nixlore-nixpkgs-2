From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Mon, 07 Mar 2022 09:43:23 +0000
Message-ID: <163066.c1060398160@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1060398160
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the nixpkgs revision 3e072546ea98db00c2364b81491b893673267827, I get:
```
nix-repl> :b nixosConfigurations.thermidor.config.services.pipewire.wireplumber.package

This derivation produced the following outputs:
  dev -> /nix/store/0xqmxnkvdn4p3a9pwfs1ddiyvrbai0qw-wireplumber-0.4.8-dev
  doc -> /nix/store/5nrq2c9csx8psxhagyvllyqd7vss5ilj-wireplumber-0.4.8-doc
  out -> /nix/store/8a0bakgzc5wdkvf0yjv0vnvv1bydzvsp-wireplumber-0.4.8
```
I haven't applied any overlays that influence wireplumber. (Checked by directly building wireplumber from your Nixpkgs PR branch)
