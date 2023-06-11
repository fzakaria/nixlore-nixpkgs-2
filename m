From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Sun, 11 Jun 2023 23:09:31 +0000
Message-ID: <237197.rc1225949985@nixpkgs.nixlore.dev>
In-Reply-To: <237197.patch.5fa3e97bef6c@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.patch.5fa3e97bef6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1225949985
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +# requires python39 due to https://stackoverflow.com/a/71902541
> +python39.pkgs.buildPythonApplication rec {
> +  pname = "easyabc";
> +  version = "1.3.8.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "jwdj";
> +    repo = pname;

```suggestion
    repo = "easyabc";
```
