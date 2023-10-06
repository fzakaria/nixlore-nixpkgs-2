From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.2.0 -> 4.3.0
Date: Fri, 06 Oct 2023 16:35:44 +0000
Message-ID: <259398.rc1348960228@nixpkgs.nixlore.dev>
In-Reply-To: <259398.patch.4b36cd01b373@nixpkgs.nixlore.dev>
References: <259398@nixpkgs.nixlore.dev> <259398.patch.4b36cd01b373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259398#discussion_r1348960228
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/dafny/default.nix b/pkgs/applications/science/logic/dafny/default.nix
> @@ -8,28 +8,33 @@
> [...]
> +  version = "4.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "dafny-lang";
>      repo = "dafny";
>      rev = "v${version}";
> -    sha256 = "sha256-RSGaOgGf3m94t3SKnvSPqz0VHhWr6NmIMtGsmOynMaM=";
> +    sha256 = "sha256-bnKaaqh1/921SRwnwqgYb31SJ8vguEBtzywPTz79S6I=";

non-blocking:
```suggestion
    hash = "sha256-bnKaaqh1/921SRwnwqgYb31SJ8vguEBtzywPTz79S6I=";
```
