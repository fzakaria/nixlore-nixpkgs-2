From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnstake: init at 0.0.2
Date: Wed, 29 Sep 2021 14:33:07 +0000
Message-ID: <139869.rc718582649@nixpkgs.nixlore.dev>
In-Reply-To: <139869.patch.24768ba7432d@nixpkgs.nixlore.dev>
References: <139869@nixpkgs.nixlore.dev> <139869.patch.24768ba7432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139869#discussion_r718582649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnstake/default.nix b/pkgs/tools/networking/dnstake/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0mjwnb0zyqnwk26f32v9vqxc9k6zcks9nn1595mf2hck5xwn86yk";
> +  };
> +
> +  vendorSha256 = "1xhzalx1x8js449w1qs2qdwbnz2s8mmypz9maj7jzl5mqfyhlwlp";
> +
> +
> +  meta = with lib; {

```suggestion
  vendorSha256 = "1xhzalx1x8js449w1qs2qdwbnz2s8mmypz9maj7jzl5mqfyhlwlp";

  meta = with lib; {
```
