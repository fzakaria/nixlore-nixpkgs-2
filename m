From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuic: init at 1.0.0
Date: Mon, 19 Jun 2023 09:32:01 +0000
Message-ID: <238489.rc1233785999@nixpkgs.nixlore.dev>
In-Reply-To: <238489.patch.88497d066bfd@nixpkgs.nixlore.dev>
References: <238489@nixpkgs.nixlore.dev> <238489.patch.88497d066bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238489#discussion_r1233785999
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuic/default.nix b/pkgs/tools/networking/tuic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pname = "tuic";
> +    version = "1.0.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "EAimTY";
> +      repo = pname;
> +      rev = "${name}-1.0.0";
> +      sha256 = "sha256-VoNr91vDqBlt9asT/dwCeYk13UNiDexNNiKwD5DSn8k=";

```suggestion
      hash = "sha256-VoNr91vDqBlt9asT/dwCeYk13UNiDexNNiKwD5DSn8k=";
```
