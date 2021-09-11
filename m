From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mimic (Mycroft's TTS engine)
Date: Sat, 11 Sep 2021 12:30:50 +0000
Message-ID: <137373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137373
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I want to use the TTS Mimic on a Debian 11. After installation, I Tried reading a text.
Cli usage give me an "alsa lib error".

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.mimic
2. mimic -t "hello world"
```console
ALSA lib conf.c:3725:(snd_config_hooks_call) Cannot open shared library libasound_module_conf_pulse.so (/nix/store/anvz12gs16zzfwcj42fnzkg70wj5v3kx-alsa-lib-1.2.4/lib/alsa-lib/libasound_module_conf_pulse.so: cannot open shared object file: No such file or directory)
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM default
audio_open_alsa: failed to open audio device default. No such file or directory
```

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@noneucat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (48.64 MiB download, 222.38 MiB unpacked):
  /nix/store/5qjycalzb9sqzvqg65kf5zimqwjabm9g-gcc-10.3.0
  /nix/store/5wvf6qy2pjijd93n4dn6vvbn45ij9fdr-linux-headers-5.12
  /nix/store/60kcip377kqab1p7ks3q9skvzm785ljg-bash-interactive-4.4-p23-doc
  /nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0
  /nix/store/7gdji02y6rbnzv5mcxcf3mwksk785y8j-stdenv-linux
  /nix/store/7wy23fyz7lszd7izsla09d5bzmc57x22-gnumake-4.3
  /nix/store/7ypcjsla15p7l1bx3dlnlsx708n293rd-expand-response-params
  /nix/store/86zys752g7fg2mwad7yhll285y9w3lym-patchelf-0.12
  /nix/store/9r0a3dipi8saq2zasp668zsk6qhqp5jb-glibc-2.32-48-dev
  /nix/store/ccb8104ais1q6mbzq98vsn5lmj2wp88f-findutils-4.7.0
  /nix/store/d6892i796730p9iggkh1xyaayiymwn98-gawk-5.1.0
  /nix/store/dn6pahjvv6b9rxdplw5jfpw8lnnyawl4-ed-1.17
  /nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info
  /nix/store/hzr3gfl4p6lriqiwqbd27yvmjwkzvbx2-diffutils-3.7
  /nix/store/lkk01rbdq39l29k9yx8fa0g8p0fhvvyn-binutils-wrapper-2.35.1
  /nix/store/nhf3114vx6v0gih1gpm3cg3fkyhnclac-gnused-4.8
  /nix/store/nzgcf0y8a7gc4rjq01nc7x8656sz5nsf-bash-interactive-4.4-p23-man
  /nix/store/r1jlizxxdpydhhfmza0sidjjrggf0i4w-bash-interactive-4.4-p23-info
  /nix/store/sgrwh6jsrshrnicqi67fck336q6ldh2d-binutils-2.35.1
  /nix/store/v7wbjl8gll2xkgnd3im55mddsd118ih8-patch-2.7.6
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/60kcip377kqab1p7ks3q9skvzm785ljg-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/r1jlizxxdpydhhfmza0sidjjrggf0i4w-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/nzgcf0y8a7gc4rjq01nc7x8656sz5nsf-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sgrwh6jsrshrnicqi67fck336q6ldh2d-binutils-2.35.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hzr3gfl4p6lriqiwqbd27yvmjwkzvbx2-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/dn6pahjvv6b9rxdplw5jfpw8lnnyawl4-ed-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/7ypcjsla15p7l1bx3dlnlsx708n293rd-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/ccb8104ais1q6mbzq98vsn5lmj2wp88f-findutils-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d6892i796730p9iggkh1xyaayiymwn98-gawk-5.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7wy23fyz7lszd7izsla09d5bzmc57x22-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/nhf3114vx6v0gih1gpm3cg3fkyhnclac-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/5wvf6qy2pjijd93n4dn6vvbn45ij9fdr-linux-headers-5.12' from 'https://cache.nixos.org'...
copying path '/nix/store/fs4mvc0f27vhf4jv6hy54vmj7m7m8lqb-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/9r0a3dipi8saq2zasp668zsk6qhqp5jb-glibc-2.32-48-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v7wbjl8gll2xkgnd3im55mddsd118ih8-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/lkk01rbdq39l29k9yx8fa0g8p0fhvvyn-binutils-wrapper-2.35.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5qjycalzb9sqzvqg65kf5zimqwjabm9g-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/86zys752g7fg2mwad7yhll285y9w3lym-patchelf-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/74kv08wjf06ifgk4dxrnra4qhzr5s1w4-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7gdji02y6rbnzv5mcxcf3mwksk785y8j-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-8-amd64, Debian GNU/Linux, 11 (bullseye)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(jferry): `"nixpkgs-21.05.2734.74d017edb67"`
 - nixpkgs: `/home/jferry/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137373
