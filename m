From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.babel
Date: Mon, 20 Mar 2023 12:17:16 +0000
Message-ID: <222180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222180
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build -f . python3.pkgs.babel --rebuild`

### Build log
`curl https://termbin.com/3ctbd`

### Additional context

cebf6aa8fd0da7d70630eb4699ba4f7e6348d6fa commit description mentions this:

>     Some tests required pytz, some tests are just broken two times a year
>     on days when EST is moving from and to daylight saving time.

so it is likely only reproducible sometimes depending on the time of the year

### Notify maintainers
@mweinelt 
### Metadata
nixpkgs master c4d958442734f9a33eacb6a06e4e656b88203d46

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222180
