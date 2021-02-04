From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.gcc fails to compile
Date: Thu, 04 Feb 2021 08:06:14 +0000
Message-ID: <111882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111882
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

`nix build -L nixpkgs.pkgsStatic.gcc`

https://gist.github.com/Atemu/dbc748ef0cdee57e9ca0dafe74665784

**Additional context**
Add any other context about the problem here.

Also broken on 20.09, 20.03 and even 19.09.

I was trying to build `pkgsStatic.borgbackup` and gcc seems to be a dependency via gdb.

Related but probably separate issue: https://github.com/NixOS/nixpkgs/issues/88956

**Notify maintainers**

@NixOS/exotic-platform-maintainers

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111882
