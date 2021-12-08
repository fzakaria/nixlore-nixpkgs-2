From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your-editor: 1206 -> 1303
Date: Wed, 08 Dec 2021 18:05:17 +0000
Message-ID: <149675.rc765102532@nixpkgs.nixlore.dev>
In-Reply-To: <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
References: <149675@nixpkgs.nixlore.dev> <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149675#discussion_r765102532
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "kammerdienerb";
> +    owner = "your-editor";
>      repo = "yed";
> -    rev = "6cdd99fe1359899b26d8967bd376fd5caa5451eb";
> -    sha256 = "0XECSolW/xPXd1v3sv9HbJMWuHGnwCOwmHoPNCUsE+w=";
> +    rev = "1b044e5704fcf8de142ae1d5a6eb45728f0d91a2";

releases seems to be tagged now
```suggestion
    rev = version;
```
