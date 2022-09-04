From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcmu-runner: init at unstable-2022-02-21
Date: Sun, 04 Sep 2022 19:07:18 +0000
Message-ID: <189734.rc962356417@nixpkgs.nixlore.dev>
In-Reply-To: <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
References: <189734@nixpkgs.nixlore.dev> <189734.patch.4572118db03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189734#discussion_r962356417
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcmu-runner/default.nix b/pkgs/os-specific/linux/tcmu-runner/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "tcmu-runner";
> +  version = "1.5.5-unstable-2022";
> +
> +  src = fetchFromGitHub {
> +    owner = "open-iscsi";
> +    repo = "tcmu-runner";
> +    rev = "364ae611ffdd7c8fb3d1e733563b636bf3b44ba6";
> +    sha256 = "SxAkpOzNB7/csEVfC6ptyyxJ8lu3YnRGiZhk4DsJnBA=";

```suggestion
    hash = "sha256-SxAkpOzNB7/csEVfC6ptyyxJ8lu3YnRGiZhk4DsJnBA=";
```
