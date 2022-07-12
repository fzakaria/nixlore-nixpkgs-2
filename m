From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 12 Jul 2022 21:39:26 +0000
Message-ID: <175212.c1182525054@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1182525054
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I tried building on unstable and got following error:

```
error: builder for '/nix/store/jn0snijxhy7d1mqib1m6zpyniycz70fg-fprintd-tod-1.90.9.drv' failed with exit code 1;
       last 10 log lines:
       > WARNING: You should add the boolean check kwarg to the run_command call.
       >          It currently defaults to false,
       >          but it will default to true in future releases of meson.
       >          See also: https://github.com/mesonbuild/meson/issues/9300
       > Configuring config.h using configuration
       > Program bash found: YES (/nix/store/3j18grljsyy4nxc078g00sy4cx6cf16g-bash-5.1-p16/bin/bash)
       >
       > src/meson.build:18:0: ERROR: gnome.gdbus_codegen keyword argument 'sources' was of type array[CustomTarget] but should have been array[str | File]
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/jn0snijxhy7d1mqib1m6zpyniycz70fg-fprintd-tod-1.90.9.drv'.
```

Maybe I jumped the gun? I've lost track of which PR I'm supposed to care about.  :smile:
