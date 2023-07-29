From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rtx_1.34.1_=E2=86=92_1.35.1?=
Date: Sat, 29 Jul 2023 01:17:25 +0000
Message-ID: <245979.c1656505142@nixpkgs.nixlore.dev>
In-Reply-To: <245979@nixpkgs.nixlore.dev>
References: <245979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245979#issuecomment-1656505142
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually tried to send a pull request, but I couldn't figure it out what's the correct hash, and for what file:

```nix
src = fetchFromGitHub {
  owner = "jdxcode";
  repo = "rtx";
  rev = "v${version}";
  sha256 = "???";
};
```
