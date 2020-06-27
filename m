From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: init at 2.0.26
Date: Sat, 27 Jun 2020 15:54:49 +0000
Message-ID: <91655.rc446539987@nixpkgs.nixlore.dev>
In-Reply-To: <91655.patch.a142770da557@nixpkgs.nixlore.dev>
References: <91655@nixpkgs.nixlore.dev> <91655.patch.a142770da557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91655#discussion_r446539987
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  passthru.python = py; # for aws_shell
> +
> +  meta = with lib; {
> +    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";
> +    description = "Unified tool to manage your AWS services";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ bhipple davegallant ];
```
If you are going to add it, please help maintain it.
