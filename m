From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: init at 2.0.26
Date: Sat, 27 Jun 2020 16:30:54 +0000
Message-ID: <91655.rc446542952@nixpkgs.nixlore.dev>
In-Reply-To: <91655.patch.a142770da557@nixpkgs.nixlore.dev>
References: <91655@nixpkgs.nixlore.dev> <91655.patch.a142770da557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91655#discussion_r446542952
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  pname = "awscli2";
> +  version = "2.0.26"; # N.B: if you change this, change botocore to a matching version too
> +
> +  src = fetchFromGitHub {
> +      owner = "aws";
> +      repo = "aws-cli";
> +      rev = version;
> +      sha256 = "sha256:1ysmr17gbcj6vs9ywzwgvd9caxwxgg9bnfvvkyks4fii34ji5qq8";

```suggestion
      hash = "sha256:1ysmr17gbcj6vs9ywzwgvd9caxwxgg9bnfvvkyks4fii34ji5qq8";
```
