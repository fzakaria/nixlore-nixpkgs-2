From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.pure: 4.1.1 -> 4.7.0
Date: Sun, 27 Aug 2023 20:31:12 +0000
Message-ID: <251847.rc1306718980@nixpkgs.nixlore.dev>
In-Reply-To: <251847.patch.07075b3ff92c@nixpkgs.nixlore.dev>
References: <251847@nixpkgs.nixlore.dev> <251847.patch.07075b3ff92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251847#discussion_r1306718980
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "4.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "pure-fish";
>      repo = "pure";
>      rev = "v${version}";
> -    sha256 = "1x1h65l8582p7h7w5986sc9vfd7b88a7hsi68dbikm090gz8nlxx";
> +    sha256 = "sha256-2ZNb6aB7rIubTfRVRb42xmCdImQmtGGubo0TBwSPHEo=";

I think the attribute should be `hash` when using the SRI format:

```suggestion
    hash = "sha256-2ZNb6aB7rIubTfRVRb42xmCdImQmtGGubo0TBwSPHEo=";
```
