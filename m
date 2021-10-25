From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] your-editor: init at 1203
Date: Mon, 25 Oct 2021 22:45:58 +0000
Message-ID: <142895.rc736019567@nixpkgs.nixlore.dev>
In-Reply-To: <142895.patch.ee6735ec2270@nixpkgs.nixlore.dev>
References: <142895@nixpkgs.nixlore.dev> <142895.patch.ee6735ec2270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142895#discussion_r736019567
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  rev = "608418f2037dc4ef5647e69fcef45302c50f138c";
> +  src = fetchFromGitHub {
> +    owner = "kammerdienerb";
> +    repo = "yed";
> +    rev = "608418f";
> +    sha256 = "KqK2lcDTn91aCFJIDg+h+QsTrl7745So5aiKCxPkeh4=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "kammerdienerb";
    repo = "yed";
    rev = "608418f2037dc4ef5647e69fcef45302c50f138c";
    sha256 = "KqK2lcDTn91aCFJIDg+h+QsTrl7745So5aiKCxPkeh4=";
  };
```
