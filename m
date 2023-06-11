From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: init at 1.3.8.6
Date: Sun, 11 Jun 2023 23:09:40 +0000
Message-ID: <237197.rc1225949996@nixpkgs.nixlore.dev>
In-Reply-To: <237197.patch.5fa3e97bef6c@nixpkgs.nixlore.dev>
References: <237197@nixpkgs.nixlore.dev> <237197.patch.5fa3e97bef6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237197#discussion_r1225949996
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "easyabc";
> +  version = "1.3.8.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "jwdj";
> +    repo = pname;
> +    rev = "6461b2c14280cb64224fc5299c31cfeef9b7d43c";
> +    sha256 = "sha256-leC3A4HQMeJNeZXArb3YAYr2mddGPcws618NrRh2Q1Y=";

```suggestion
    hash = "sha256-leC3A4HQMeJNeZXArb3YAYr2mddGPcws618NrRh2Q1Y=";
```
