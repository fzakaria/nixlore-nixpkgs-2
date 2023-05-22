From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tf-summarize: init at 0.3.2
Date: Mon, 22 May 2023 19:39:54 +0000
Message-ID: <233472.rc1200966665@nixpkgs.nixlore.dev>
In-Reply-To: <233472.patch.a747424efa38@nixpkgs.nixlore.dev>
References: <233472@nixpkgs.nixlore.dev> <233472.patch.a747424efa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233472#discussion_r1200966665
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tf-summarize/default.nix b/pkgs/applications/networking/cluster/tf-summarize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    version = "development";
> +  };
> +
> +  meta = with lib; {
> +    description = "Command-line utility to print the summary of the terraform plan";
> +    homepage = "https://github.com/dineshba/tf-summarize";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pmagalhaes ];

```suggestion
    maintainers = with maintainers; [ pjrm ];
```
This has to match the attribute you set in maintainer-list.nix
