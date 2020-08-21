From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Fri, 21 Aug 2020 13:27:12 +0000
Message-ID: <95863.rc474695445@nixpkgs.nixlore.dev>
In-Reply-To: <95863.r472486226@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.r472486226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r474695445
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pylode/default.nix b/pkgs/applications/misc/pylode/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "pylode";
> +  version = "2.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "RDFLib";
> +    repo = "pyLODE";
> +    rev = version;
> +    sha256 = "sha256:01a6b916r32irnllfr0rxz2mn9v6xn94lrgjdb8dhkki9ninqddy";

```suggestion
    sha256 = "01a6b916r32irnllfr0rxz2mn9v6xn94lrgjdb8dhkki9ninqddy";
```
Redundant
