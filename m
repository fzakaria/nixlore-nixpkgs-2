From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdk-go: init at 1.0.4
Date: Mon, 11 Oct 2021 01:15:51 +0000
Message-ID: <140946.rc725734603@nixpkgs.nixlore.dev>
In-Reply-To: <140946.patch.9bf9e3423be5@nixpkgs.nixlore.dev>
References: <140946@nixpkgs.nixlore.dev> <140946.patch.9bf9e3423be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140946#discussion_r725734603
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cdk-go/default.nix b/pkgs/tools/security/cdk-go/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # At least one test is outdated
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Container penetration toolkit";
> +    homepage = "https://github.com/cdk-team/CDK";
> +    license = with licenses; [ gpl2Only ];
> +    maintainers = with maintainers; [ fab ];

```suggestion
    maintainers = with maintainers; [ fab ];
    mainProgram = "cdk";
```
