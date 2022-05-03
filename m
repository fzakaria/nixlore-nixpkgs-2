From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balena Etcher is broken
Date: Tue, 03 May 2022 10:45:03 +0000
Message-ID: <153537.c1115961395@nixpkgs.nixlore.dev>
In-Reply-To: <153537@nixpkgs.nixlore.dev>
References: <153537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153537#issuecomment-1115961395
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was fixed:

![Screenshot from 2022-05-03 12-43-07](https://user-images.githubusercontent.com/91113/166440082-7541cda3-c9f3-449b-a244-79dacbfb9dcb.png)

But it is reported to be insecure, so you have to run it like this:

`NIXPKGS_ALLOW_INSECURE=1 nix run nixpkgs#etcher --impure`
