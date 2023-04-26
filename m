From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Wed, 26 Apr 2023 22:12:17 +0000
Message-ID: <228401.rc1178446446@nixpkgs.nixlore.dev>
In-Reply-To: <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev> <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#discussion_r1178446446
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-9fFvJJlDzBmbI7hes/wfjAk1Cl2H55T5n8HLnUmDw/c=";
> +
> +  meta = with lib; {
> +    description = "A runner for `mdbooks` to keep your documentation tested.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ phaer ];
> +    homepage = "https://github.com/Byron/termbook/";

this is nice for tooling (e.g. [nixpkgs-update](https://github.com/ryantm/nixpkgs-update) and [nix-update](https://github.com/Mic92/nix-update)) to generate more useful messages, also it would be nice if these were moved up, right under `description`

```suggestion
    homepage = "https://github.com/Byron/termbook/";
    changelog = "https://github.com/Byron/termbook/blob/${src.rev}/CHANGELOG.md";
```
