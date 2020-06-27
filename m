From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: init at 2.0.26
Date: Sat, 27 Jun 2020 15:59:02 +0000
Message-ID: <91655.rc446540345@nixpkgs.nixlore.dev>
In-Reply-To: <91655.patch.a142770da557@nixpkgs.nixlore.dev>
References: <91655@nixpkgs.nixlore.dev> <91655.patch.a142770da557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91655#discussion_r446540345
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
> +    rm $out/bin/aws.cmd
> +  '';
> +
> +  passthru.python = py; # for aws_shell
> +
> +  meta = with lib; {
> +    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";

```suggestion
    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";
    changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
```
