From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Sun, 20 Dec 2020 16:32:46 +0000
Message-ID: <104920.rc546399327@nixpkgs.nixlore.dev>
In-Reply-To: <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r546399327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -142,6 +142,7 @@ in
>    handbrake = handleTestOn ["x86_64-linux"] ./handbrake.nix {};
>    haproxy = handleTest ./haproxy.nix {};
>    hardened = handleTest ./hardened.nix {};
> +  herbstluftwm = handleTest ./herbstluftwm.nix {}

```suggestion
  herbstluftwm = handleTest ./herbstluftwm.nix {};
```
