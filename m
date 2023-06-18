From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deqp-runner: init at 0.16.1
Date: Sun, 18 Jun 2023 11:26:44 +0000
Message-ID: <238325.rc1233258343@nixpkgs.nixlore.dev>
In-Reply-To: <238325.patch.02379010eec6@nixpkgs.nixlore.dev>
References: <238325@nixpkgs.nixlore.dev> <238325.patch.02379010eec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238325#discussion_r1233258343
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/deqp-runner/default.nix b/pkgs/tools/graphics/deqp-runner/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-G4fxtpIhwAVleJ+0rN1+ZhKWw7QbWTB5aLUa3EdFyvA=";
> +
> +  meta = with lib; {
> +    description = "A VK-GL-CTS/dEQP wrapper program to parallelize it across CPUs and report results against a baseline";
> +    homepage = "https://gitlab.freedesktop.org/anholt/deqp-runner";
> +    license = licenses.mit;

```suggestion
    license = licenses.mit;
    platforms = platforms.linux;
```
