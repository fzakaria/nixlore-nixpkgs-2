From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundwireserver: init at 3.0
Date: Sat, 20 Nov 2021 18:26:34 +0000
Message-ID: <146643.rc753700812@nixpkgs.nixlore.dev>
In-Reply-To: <146643.patch.bc8d1dfa8397@nixpkgs.nixlore.dev>
References: <146643@nixpkgs.nixlore.dev> <146643.patch.bc8d1dfa8397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146643#discussion_r753700812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundwireserver/default.nix b/pkgs/applications/audio/soundwireserver/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +qt5.mkDerivation {
> +  pname = "soundwire";
> +  version = "3.0";
> +
> +  src = fetchzip {
> +    url = "https://georgielabs.net/SoundWire_Server_linux64.tar.gz";

```suggestion
    url = "https://web.archive.org/web/20211120182526/https://georgielabs.net/SoundWire_Server_linux64.tar.gz";
```
