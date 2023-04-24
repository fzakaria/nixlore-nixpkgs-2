From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Mon, 24 Apr 2023 22:52:52 +0000
Message-ID: <202692.rc1175846997@nixpkgs.nixlore.dev>
In-Reply-To: <202692.patch.47cbfbb6d761@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.patch.47cbfbb6d761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1175846997
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  version = "unstable-2023-03-14";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "Incubator";
> +    repo = "loupe";
> +    rev = "889c818c14179e3f4755fb56f38d1af603e009cf";
> +    hash = "sha256-9FNUAypm2GAd8/deEbNhCV+eIEGxOBCzFyytKaK9dnw=";

```suggestion
    rev = finalAttrs.version;
    hash = "sha256-0jGffLjewybXljz58R9wuOKKOq56nzlxztgYh0fYrzM=";
```
