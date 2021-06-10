From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Thu, 10 Jun 2021 18:02:57 +0000
Message-ID: <113661.rc649409809@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649409809
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/switchs.nix b/lib/switchs.nix
> @@ -0,0 +1,75 @@
> [...]
> +         complex-clause-1
> +         ..
> +         complex-clause-k
> +       ] default-out
> +       ```
> +       where a complex-clause is either a simple-clause
> +       or has the form { cases = [ p1 .. pn ]; out = r; }
> +       in which case the first branch such as all `pi x` are true

```suggestion
       in which case the first branch such as all `pi xi` are true
```
