From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: lua-unbound
Date: Fri, 18 Mar 2022 11:09:07 +0000
Message-ID: <164571.c1072307118@nixpkgs.nixlore.dev>
In-Reply-To: <164571@nixpkgs.nixlore.dev>
References: <164571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164571#issuecomment-1072307118
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With tis variant error:
```
error: undefined variable 'super'

       at /home/test/nixpkgs/pkgs/development/lua-modules/overrides.nix:260:16:

          259|
          260|   luaunbound = super.luaunbound.override({
             |                ^
          261|     externalDeps = [

```
