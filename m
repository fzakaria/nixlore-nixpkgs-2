From: "TheCapsLock" <TheCapsLock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dog installs a package which has been dead for at least 12 years
Date: Thu, 25 Jun 2026 08:44:29 +0000
Message-ID: <226719.c4797418604@nixpkgs.nixlore.dev>
In-Reply-To: <226719@nixpkgs.nixlore.dev>
References: <226719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226719#issuecomment-4797418604
X-GitHub-Login: TheCapsLock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is definitely not happening

Sorry but this happens.

```shell
dog A google.com                                                                                                                                       :(
dog: A: No such file or directory
dog: google.com: No such file or directory
```

Confirmed by : https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/do/dog/package.nix#L33
