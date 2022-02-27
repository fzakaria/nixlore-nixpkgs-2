From: "jeremyherve" <jeremyherve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix installation fails on Ubuntu 20.04
Date: Sun, 27 Feb 2022 17:11:00 +0000
Message-ID: <162099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162099
X-GitHub-Login: jeremyherve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command :
```console
sh <(curl -L https://nixos.org/nix/install)
```
presented here fails :
https://nixos.org/manual/nix/stable/installation/installing-binary.html

with the following error message:
```console
jdh@thinkpad:~$ sh <(curl -L https://nixos.org/nix/install)
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  4046  100  4046    0     0  25646      0 --:--:-- --:--:-- --:--:-- 25646
downloading Nix 2.6.1 binary tarball for x86_64-linux from 'https://releases.nixos.org/nix/nix-2.6.1/nix-2.6.1-x86_64-linux.tar.xz' to '/tmp/nix-binary-tarball-unpack.Ee7wkn1erc'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0Warning: Failed to create the file 
Warning: /tmp/nix-binary-tarball-unpack.Ee7wkn1erc/nix-2.6.1-x86_64-linux.tar.x
Warning: z: No such file or directory
  0 27.3M    0  1102    0     0  15328      0  0:31:07 --:--:--  0:31:07 15521
curl: (23) Failure writing output to destination
/dev/fd/63: failed to download 'https://releases.nixos.org/nix/nix-2.6.1/nix-2.6.1-x86_64-linux.tar.xz'
```Edit:
Sorry and thanks to 21stce and wamserma.
Ticket closed because on the wrong place.
Moved here : https://github.com/NixOS/nix/issues/6199

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162099
