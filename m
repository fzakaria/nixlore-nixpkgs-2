From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parlatype: restore, 2.1 -> 3.1
Date: Wed, 12 Oct 2022 12:14:10 +0000
Message-ID: <195379.rc993378306@nixpkgs.nixlore.dev>
In-Reply-To: <195379.rc991720202@nixpkgs.nixlore.dev>
References: <195379@nixpkgs.nixlore.dev> <195379.rc991720202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195379#discussion_r993378306
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "parlatype";
> +  version = "3.1";
> +
> +  src = fetchFromGitHub {
> +    owner  = "gkarsay";
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "1a4xlsbszb50vnz1g7kf7hl7aywp7s7xaravkcx13csn0a7l3x45";

```console
$ grep -Er 'repo {2,}=' | wc -l
370
```

There are plenty of packages that are formatted like this, but sure.
