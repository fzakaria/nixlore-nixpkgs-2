From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/stdenv on powerpc64-linux (big-endian)
Date: Fri, 26 Jan 2024 23:48:45 +0000
Message-ID: <253715.c1912838317@nixpkgs.nixlore.dev>
In-Reply-To: <253715@nixpkgs.nixlore.dev>
References: <253715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253715#issuecomment-1912838317
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608

End desire is
```
user@talos:~$ sudo sh <(curl -L https://nixos.org/nix/install) --no-daemon
[sudo] password for user: 
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  4052  100  4052    0     0   8327      0 --:--:-- --:--:-- --:--:--  263k
/dev/fd/63: sorry, there is no binary distribution of Nix for your platform
user@talos:~$ curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
nix-installer: unknown CPU type: ppc64le
```
To work.
