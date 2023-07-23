From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Sun, 23 Jul 2023 20:43:33 +0000
Message-ID: <244643.c1646955284@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1646955284
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mode89 

> The installer should not be removing files it didn't create in the first place: there's a potential for disaster doing this.

I agree with this statement, less unexpected behaviors is better.

Is there a reason why you can simply use `nixos-install -I nixos-config=/path/to/configuration.nix` ?
