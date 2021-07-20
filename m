From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ppp: 2.4.8 -> 2.4.9
Date: Tue, 20 Jul 2021 21:51:14 +0000
Message-ID: <130853.rc673517939@nixpkgs.nixlore.dev>
In-Reply-To: <130853.patch.b37087603eac@nixpkgs.nixlore.dev>
References: <130853@nixpkgs.nixlore.dev> <130853.patch.b37087603eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130853#discussion_r673517939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ppp/default.nix b/pkgs/tools/networking/ppp/default.nix
> @@ -1,42 +1,27 @@
> [...]
>      repo = "ppp";
>      rev = "ppp-${version}";
> -    sha256 = "1i88m79h6g3fzsb4yw3k8bq1grsx3hsyawm7id2vcaab0gfqzjjv";
> +    sha256 = "sha256-8+nbqRNfKPLDx+wmuKSkv+BSeG72hKJI4dNqypqeEK4=";
>    };
>  
>    patches =
>      [

```suggestion
  patches = [
```
