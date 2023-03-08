From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LoadCredential doesn't result in a credential file being created
Date: Wed, 08 Mar 2023 03:24:28 +0000
Message-ID: <157449.c1459299764@nixpkgs.nixlore.dev>
In-Reply-To: <157449@nixpkgs.nixlore.dev>
References: <157449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157449#issuecomment-1459299764
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone stumbling across this, as this happened to me too when running NixOS on LXD (on a NixOS host), here is a config snippet that may help:

```nix
boot.specialFileSystems."/run".options = [ "rshared" ];
```
