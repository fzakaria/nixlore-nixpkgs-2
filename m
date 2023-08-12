From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `davinci-resolve`
Date: Sat, 12 Aug 2023 13:35:14 +0000
Message-ID: <248725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248725
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Build `davinci-resolve`

### Build log

```
building Nix...
building the system configuration...
these 26 derivations will be built:
  /nix/store/c0fqr4z85dsby3nja5ms11g8ivyaw0bk-python-2.7.18.6.drv
  /nix/store/4gpp4ld121qbnaf51cprws2ddr1pahx9-davinci-resolve-usr-target.drv
  /nix/store/cznakf454m8j33c2rvwrhqckmmx7wh70-davinci-resolve-fhs.drv
  /nix/store/i1cikcaihny14wa8y2kfsypj6fc2riif-appimage-run-usr-target.drv
  /nix/store/n1zcmdn1l8fv621p71cx9spjsxqqdbfn-appimage-run-fhs.drv
  /nix/store/y53y4xzg0jv8hggvxq98z1q4y5qhg86z-appimage-run-init.drv
  /nix/store/drnp7hhysqj0iiw2qkvxj27lxv8gazq3-appimage-run.drv
  /nix/store/kd2jn0n6z9il1rvj7gfql96a5388lv8r-davinci-resolve-src.zip.drv
  /nix/store/iyil2h025dz3ings7ryhgbjipf4kzwgx-davinci-resolve-17.4.3.drv
  /nix/store/hz2ci9dvpzn2g2pam38f57mgrvvdrncq-davinci-wrapper.drv
  /nix/store/h1ax00m1kwq33v4y826qnmgl5k8cz5is-davinci-resolve-init.drv
  /nix/store/v797jsc6phbx64q7ngg8w2n5j98g6jyh-davinci-resolve-bwrap.drv
  /nix/store/5jrpfc563vwpk5g8k868cqq04lv8kk58-davinci-resolve.drv
  /nix/store/dj508y5jjh1qlkfkj83ygix2hwbx00bm-system-path.drv
  /nix/store/d2pj7qrs114m48glsxcm7k0k2pxpdrhl-dbus-1.drv
  /nix/store/6w1rsj2l01gk2jchvhdjhg5c4i64jcsh-X-Restart-Triggers.drv
  /nix/store/ji070smfjypvll7yydapj9s263qq9v50-unit-dbus.service.drv
  /nix/store/lx3zffz7h8sphz5v6zrbsfdl1ci72vbx-unit-systemd-fsck-.service.drv
  /nix/store/nxlkqchqmc2wnjys7awlvsmn3yxmygi4-X-Restart-Triggers.drv
  /nix/store/qbvh5c6f2i00m2b0mdjs9qvljsgyd4nf-unit-polkit.service.drv
  /nix/store/y6319sqk0lxq98zcrncl4v9g4r9br21x-unit-accounts-daemon.service.drv
  /nix/store/12avf3hsz8piypa3ahp8y8hg4vkw0llw-system-units.drv
  /nix/store/cijilk0ypvxzp2i4dsandqcz01drmfmq-unit-dbus.service.drv
  /nix/store/cr58bm327p1algwkdgp126kj85cng197-user-units.drv
  /nix/store/qi9djgdymbp1cxrzwgvrrv1p978ww0cx-etc.drv
  /nix/store/81s03znkspd7155bxgsb8c2vdi9wp979-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.05.2726.18784aac1013.drv
building '/nix/store/c0fqr4z85dsby3nja5ms11g8ivyaw0bk-python-2.7.18.6.drv'...
building '/nix/store/kd2jn0n6z9il1rvj7gfql96a5388lv8r-davinci-resolve-src.zip.drv'...
building '/nix/store/i1cikcaihny14wa8y2kfsypj6fc2riif-appimage-run-usr-target.drv'...
unpacking sources
unpacking source archive /nix/store/7ind79mc0821zr08f48qmczfjafx5p16-source
warning: collision between `/nix/store/yrzxyl3mwnriayakj75cgjn2phzha3hz-glibc-multi-2.37-8/lib/locale/locale-archive' and `/nix/store/6bidbl0zsb166j50j1d3zkjjhq5b5rr5-glibc-locales-2.37-8/lib/locale/locale-archive'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/machine-id' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/machine-id' -> `/host/etc/machine-id'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/group' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/group' -> `/host/etc/group'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/login.defs' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/login.defs' -> `/host/etc/login.defs'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/pam.d' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/pam.d' -> `/host/etc/pam.d'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/nix' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/nix' -> `/host/etc/nix'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/static' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/static' -> `/host/etc/static'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/passwd' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/passwd' -> `/host/etc/passwd'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/shadow' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/shadow' -> `/host/etc/shadow'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/hosts' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/hosts' -> `/host/etc/hosts'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/localtime' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/localtime' -> `/host/etc/localtime'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/profiles' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/profiles' -> `/host/etc/profiles'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/asound.conf' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/asound.conf' -> `/host/etc/asound.conf'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/fonts' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/fonts' -> `/host/etc/fonts'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/resolv.conf' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/resolv.conf' -> `/host/etc/resolv.conf'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/nsswitch.conf' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/nsswitch.conf' -> `/host/etc/nsswitch.conf'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/sudoers.d' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/sudoers.d' -> `/host/etc/sudoers.d'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/os-release' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/os-release' -> `/host/etc/os-release'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/zoneinfo' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/zoneinfo' -> `/host/etc/zoneinfo'
warning: creating dangling symlink `/nix/store/q56cxbrw6y2i0544ck69j0vpy87knil6-appimage-run-usr-target//etc/sudoers' -> `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/sudoers' -> `/host/etc/sudoers'
warning: collision between `/nix/store/2la3yai9gk0i7fl4lnqkzhv5rww7nff9-shadow-4.13/etc/login.defs' and dangling symlink `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/login.defs'
warning: collision between `/nix/store/2la3yai9gk0i7fl4lnqkzhv5rww7nff9-shadow-4.13/etc/pam.d' and dangling symlink `/nix/store/bikrx7d0fzjrxy3a5jxsi21azv5nllil-appimage-run-chrootenv-etc/etc/pam.d'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/sl/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/sl/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/vi/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/vi/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/pt/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/pt/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/sv/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/sv/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/af/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/af/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/gl/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/gl/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ga/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ga/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/tr/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/tr/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/hu/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/hu/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/en@boldquot/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/en@boldquot/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/fi/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/fi/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/lt/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/lt/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/it/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/it/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ko/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ko/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/el/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/el/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/da/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/da/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ro/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ro/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ru/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ru/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/et/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/et/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/eo/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/eo/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/uk/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/uk/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/id/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/id/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/nb/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/nb/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/zh_CN/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/zh_CN/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/bg/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/bg/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/de/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/de/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/fr/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/fr/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/cs/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/cs/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/zh_TW/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/zh_TW/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ca/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ca/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/pt_BR/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/pt_BR/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/pl/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/pl/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/es/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/es/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/en@quot/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/en@quot/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/sk/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/sk/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/sr/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/sr/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/nl/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/nl/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/ja/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/ja/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/share/locale/hr/LC_MESSAGES/bash.mo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/share/locale/hr/LC_MESSAGES/bash.mo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/bin/bash' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/bin/bash'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/bin/bashbug' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/bin/bashbug'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/bin/sh' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/bin/sh'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/basename' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/basename'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/unlink' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/unlink'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/print' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/print'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/seq' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/seq'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/rmdir' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/rmdir'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/getconf' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/getconf'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/strftime' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/strftime'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/printenv' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/printenv'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/setpgid' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/setpgid'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/whoami' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/whoami'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/tee' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/tee'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/uname' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/uname'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/loadables.h' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/loadables.h'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/dirname' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/dirname'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/head' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/head'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/cut' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/cut'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/id' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/id'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/dsv' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/dsv'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/accept' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/accept'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/stat' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/stat'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/tty' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/tty'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/sync' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/sync'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/finfo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/finfo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/mypid' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/mypid'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/mkfifo' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/mkfifo'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/sleep' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/sleep'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/csv' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/csv'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/mktemp' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/mktemp'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/fdflags' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/fdflags'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/truefalse' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/truefalse'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/push' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/push'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/realpath' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/realpath'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/logname' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/logname'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/Makefile.sample' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/Makefile.sample'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/mkdir' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/mkdir'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/rm' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/rm'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/pathchk' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/pathchk'
warning: collision between `/nix/store/kxkdrxvc3da2dpsgikn8s2ml97h88m46-bash-interactive-5.2-p15/lib/bash/ln' and `/nix/store/w9qcw0mjijf4jl3jbj6j80rv4rfzhmfh-bash-interactive-5.2-p15/lib/bash/ln'
warning: collision between `/nix/store/h8rf3zb9z2k16mdxs2hnk3vl8p44hjpy-bash-interactive-5.2-p15-man/share/man/man1/bash.1.gz' and `/nix/store/n7ip23ha8jjdyrqk459g1a1yrkyyyrls-bash-interactive-5.2-p15-man/share/man/man1/bash.1.gz'
warning: collision between `/nix/store/h8rf3zb9z2k16mdxs2hnk3vl8p44hjpy-bash-interactive-5.2-p15-man/share/man/man1/bashbug.1.gz' and `/nix/store/n7ip23ha8jjdyrqk459g1a1yrkyyyrls-bash-interactive-5.2-p15-man/share/man/man1/bashbug.1.gz'
curl: (3) URL rejected: Malformed input to a URL function
error: builder for '/nix/store/kd2jn0n6z9il1rvj7gfql96a5388lv8r-davinci-resolve-src.zip.drv' failed with exit code 3
error: 1 dependencies of derivation '/nix/store/iyil2h025dz3ings7ryhgbjipf4kzwgx-davinci-resolve-17.4.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hz2ci9dvpzn2g2pam38f57mgrvvdrncq-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h1ax00m1kwq33v4y826qnmgl5k8cz5is-davinci-resolve-init.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-python-2.7.18.6.drv-0/source/Modules': Directory not empty
error: 1 dependencies of derivation '/nix/store/v797jsc6phbx64q7ngg8w2n5j98g6jyh-davinci-resolve-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5jrpfc563vwpk5g8k868cqq04lv8kk58-davinci-resolve.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dj508y5jjh1qlkfkj83ygix2hwbx00bm-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/81s03znkspd7155bxgsb8c2vdi9wp979-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.05.2726.18784aac1013.drv' failed to build
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@jshcmpbll

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.2726.18784aac1013`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248725
