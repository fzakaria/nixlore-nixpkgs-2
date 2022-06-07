From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wfdb: init at 10.6.2
Date: Tue, 07 Jun 2022 02:30:11 +0000
Message-ID: <176334.rc890711682@nixpkgs.nixlore.dev>
In-Reply-To: <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
References: <176334@nixpkgs.nixlore.dev> <176334.patch.ea894638b4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176334#discussion_r890711682
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wfdb/default.nix b/pkgs/tools/misc/wfdb/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://physionet.org/static/published-projects/wfdb/wfdb-software-package-${version}.zip";
> +    sha256 = "sha256-ZNG1hOABdx6KEao5/7gd3nnVj5udfcS/BQullCn03QA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    which # Used by ./configure to find build-time dependencies

```suggestion
    which
```
