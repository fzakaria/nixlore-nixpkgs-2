From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 10:53:55 +0000
Message-ID: <181009.c1181613640@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181613640
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that branch has significantly more changes over `main` than we made. we did this:

Sorry if I was unclear, I'm not on `main` that branch doesn't (yet) use the lollypops module at all. I the original issue I linked to the `go-task` branch but I should maybe have clarified that more explicitely.

> * https://github.com/pinpox/nixos/blob/go-task/modules/lollypops-common/default.nix#L4

@roberth 
> Corollarily, the circular dependency only occurs when `specialArgs` is incomplete.

Does that mean I'm missing something in `specialArgs` and I can resolve the problem by adding it?
