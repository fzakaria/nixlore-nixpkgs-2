From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mml: init at 1.0.0
Date: Tue, 03 Oct 2023 08:46:38 +0000
Message-ID: <258758.rc1343738513@nixpkgs.nixlore.dev>
In-Reply-To: <258758.r1654671065@nixpkgs.nixlore.dev>
References: <258758@nixpkgs.nixlore.dev> <258758.r1654671065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258758#discussion_r1343738513
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mml/default.nix b/pkgs/tools/text/mml/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    installShellCompletion --cmd mml \
> +      --bash <($out/bin/mml completion bash) \
> +      --fish <($out/bin/mml completion fish) \
> +      --zsh <($out/bin/mml completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI to compile MML messages to MIME messages and interpret MIME messages as MML messages.";

Must not end in a period, https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
```suggestion
    description = "CLI to compile MML messages to MIME messages and interpret MIME messages as MML messages";
```
