From: "kshen000" <kshen000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 13 Dec 2025 22:51:47 +0000
Message-ID: <225743.c3649891571@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3649891571
X-GitHub-Login: kshen000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Dell (Precision 5680) on nixos 25.11 and kernel 6.18.0 failed to build the kernel patch + libcamera overlay.
Here is error message:
```
stderr:

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig

Fontconfig error: No writable cache directories
        /homeless-shelter/.cache/fontconfig
        /var/cache/fontconfig



Summary of Failures:

26/26 test-language-specs       TIMEOUT        30.28s   killed by signal 15 SIGTERM

Ok:                25  
Fail:              0   
Timeout:           1   

Full log written to /build/gtksourceview-5.18.0/build/meson-logs/testlog.txt
  CC [M]  net/sched/act_meta_mark.o
  CC [M]  drivers/leds/leds-aw2013.o
Generated derived dicts/emoji-de_CH.dict
Generated derived dicts/emoji-doi.dict
58/78 gjs:Debugger / backtrace command                 OK              4.55s   1 subtests passed
  CC [M]  crypto/blake2b_generic.o
   Compiling zbus v5.10.0
  CC      lib/crypto/utils.o
  CC      arch/x86/mm/pat/memtype_interval.o
error: Cannot build '/nix/store/g7firagbs8kjgyqlx31h4ricapgcql1l-gtksourceview-5.18.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3wms7568zwb0pyy6x0a253svb9d3jp21-gtksourceview-5.18.0
         /nix/store/4d7brlg13s1alr2wclbp346i9835gd0m-gtksourceview-5.18.0-devdoc
         /nix/store/zg7f5ll5is7agpfp0dd9myxkz3v46mal-gtksourceview-5.18.0-dev
error: Cannot build '/nix/store/ghsnzzhyc04x1yb974573q68bd47fsp8-gnome-calculator-49.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3fc1w175wpr4v73zqzh916bzv2kvh39v-gnome-calculator-49.2
error: Cannot build '/nix/store/5c98grh20dcgdx94i23k4i29r3gfp882-libspelling-0.4.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5y43afrabbiscqcaxfkcldx6rynzil69-libspelling-0.4.9-dev
         /nix/store/7cij1j812smy52vmi5lhhvg4731i3xkq-libspelling-0.4.9
         /nix/store/ayal8n2hwqwsg57fbz3hlrlxd46rgb1y-libspelling-0.4.9-devdoc
error: Cannot build '/nix/store/s1ymbnfk815fl2vsw2c78p00awx1nxqv-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/arlmik5jx1xv6z7h6wf9idc26360nkcm-system-path
error: Cannot build '/nix/store/y6vqijcwa40w9mvqxavllmxjaq1rwvf1-nixos-system-nixos-laptop-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/277jcs2vbq9mswlq3kasbmp5xiingap0-nixos-system-nixos-laptop-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
