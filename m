From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a different Go version on buildGoModule
Date: Tue, 25 Jan 2022 02:45:00 +0000
Message-ID: <156650.c1020754486@nixpkgs.nixlore.dev>
In-Reply-To: <156650@nixpkgs.nixlore.dev>
References: <156650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156650#issuecomment-1020754486
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  vault = callPackage ../tools/security/vault {
    buildGoModule = buildGo117Module;
  };
```
