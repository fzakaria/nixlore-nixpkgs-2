From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 19:10:48 +0000
Message-ID: <130469.rc671732976@nixpkgs.nixlore.dev>
In-Reply-To: <130469@nixpkgs.nixlore.dev>
References: <130469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130469#discussion_r671732976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/maude/default.nix b/pkgs/development/interpreters/maude/default.nix
> @@ -2,26 +2,20 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://maude.cs.illinois.edu/w/images/d/d3/Maude-${version}.tar.gz";
>      sha256 = "b112d7843f65217e3b5a9d40461698ef8dab7cbbe830af21216dfb924dc88a2f";
>    };
>  
> +  fullMaude = fetchurl {
> +    url = "http://maude.cs.illinois.edu/w/images/0/0a/Full-Maude-${version}.zip";

```suggestion
    url = "https://maude.cs.illinois.edu/w/images/d/d3/Maude-${version}.tar.gz";
    sha256 = "b112d7843f65217e3b5a9d40461698ef8dab7cbbe830af21216dfb924dc88a2f";
  };

  fullMaude = fetchurl {
    url = "https://maude.cs.illinois.edu/w/images/0/0a/Full-Maude-${version}.zip";
```
