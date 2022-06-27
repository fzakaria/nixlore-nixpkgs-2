From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmind: failed to build
Date: Mon, 27 Jun 2022 08:19:14 +0000
Message-ID: <179193.c1167034785@nixpkgs.nixlore.dev>
In-Reply-To: <179193@nixpkgs.nixlore.dev>
References: <179193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179193#issuecomment-1167034785
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install log when installing via `nix-env -i` is not exactly the same :  

```console
…
building '/nix/store/zpkmqbw3fblb9ac0r046j0l9xf80lh75-source.drv'...
building '/nix/store/5f4g4rmnhcnw5r8nsvw5ila0cn1kbzix-xmind.png?h=xmind.drv'...

trying https://xmind.net/xmind/downloads/xmind-8-update8-linux.zip

trying https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download xmind.png?h=xmind from any mirror
error: builder for '/nix/store/5f4g4rmnhcnw5r8nsvw5ila0cn1kbzix-xmind.png?h=xmind.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://aur.archlinux.org/cgit/aur.git/plain/xmind.png?h=xmind
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download xmind.png?h=xmind from any mirror
       For full logs, run 'nix log /nix/store/5f4g4rmnhcnw5r8nsvw5ila0cn1kbzix-xmind.png?h=xmind.drv'.
error: 1 dependencies of derivation '/nix/store/z6d2arkdfnb31q5nyk84wfk69ganrg76-xmind-8-update8.drv' failed to build
 !  ~                                                                                                                             29.4s  lun. 27 juin 2022 10:15:11
```
