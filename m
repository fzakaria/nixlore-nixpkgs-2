From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.4-498 -> 0.9.6
Date: Thu, 03 Jun 2021 10:29:53 +0000
Message-ID: <125395.rc644678615@nixpkgs.nixlore.dev>
In-Reply-To: <125395.patch.b556b25aad59@nixpkgs.nixlore.dev>
References: <125395@nixpkgs.nixlore.dev> <125395.patch.b556b25aad59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125395#discussion_r644678615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -5,41 +5,36 @@
> [...]
> -    repo = "fritzing-parts";
> -    name = "fritzing-parts";
> -    rev = partsSha;
> -    sha256 = "0spka33a5qq34aq79j01arw1aly4vh0hzv7mahryhdlcdk22qqvc";
> +    owner  = "fritzing";
> +    repo   = "fritzing-parts";
> +    name   = "fritzing-parts";
> +    rev    = "${partsSha}";

```suggestion
    rev    = partsSha;
```
