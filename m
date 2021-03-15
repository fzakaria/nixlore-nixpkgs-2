From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.5p2 -> 1.9.6
Date: Mon, 15 Mar 2021 15:25:33 +0000
Message-ID: <116423.c799509481@nixpkgs.nixlore.dev>
In-Reply-To: <116423@nixpkgs.nixlore.dev>
References: <116423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116423#issuecomment-799509481
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116423` at c18933f4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud <https://gist.github.com/5bea081b30fc9fc173793054ae1332a9>
- interlock <https://gist.github.com/ed224f1a035f6e2e2c41b301fb2ed8a4>
- lxqt.lxqt-sudo <https://gist.github.com/4aed3840e4bb0b30d8ac76b183e93bc8>
- passExtensions.pass-tomb <https://gist.github.com/9617264e7231d1747db8c0d0dbbd13bf>
- qsudo <https://gist.github.com/6d40c702daa32bfd427afd4cff6e2216>
- sudo <https://gist.github.com/584c9c40586d87e72f46311dc925c63b>
- tomb <https://gist.github.com/7607d6361297cc0b2e795aacb7d1dd00>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:45:3:
```
   |
45 |   configureFlagsArray = [
   |   ^
```
--------

Result of `nixpkgs-review pr 116423` at c18933f4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- mysql-workbench

  7 packages built successfully:

- charliecloud <https://gist.github.com/9602e7659ac6b70a14eb252f488fbf5c>
- interlock <https://gist.github.com/7fd1943341e7eebae13b7d13ec3986a1>
- lxqt.lxqt-sudo <https://gist.github.com/136d511ea608d09e2d2aa9007cddc4d8>
- passExtensions.pass-tomb <https://gist.github.com/21816d2b50e2cb5e3225107130deed48>
- qsudo <https://gist.github.com/e6c2da903c62cf501cbd4a45d1fa96bb>
- sudo <https://gist.github.com/121a0ae8fba30e37e55da524ecf69d78>
- tomb <https://gist.github.com/86d1bcf561e6bb469d2f5b3cf791f809>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:45:3:
```
   |
45 |   configureFlagsArray = [
   |   ^
```
