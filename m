From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: 0.5.3 -> 0.5.4
Date: Fri, 27 Jan 2023 13:10:13 +0000
Message-ID: <212628.rc1088945022@nixpkgs.nixlore.dev>
In-Reply-To: <212628.patch.fc4eb8d40ac2@nixpkgs.nixlore.dev>
References: <212628@nixpkgs.nixlore.dev> <212628.patch.fc4eb8d40ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212628#discussion_r1088945022
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -2,19 +2,28 @@
> [...]
>    pname = "nanovna-saver";
> -  version = "0.5.3";
> +  version = "0.5.4";
>  
>    src = fetchFromGitHub {
>      owner = "NanoVNA-Saver";
>      repo = pname;
>      rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
