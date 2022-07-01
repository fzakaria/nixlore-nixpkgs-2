From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 01 Jul 2022 22:47:10 +0000
Message-ID: <179817.rc912279407@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912279407
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  version = "0.7.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "YaLTeR";
> +    repo = "video-trimmer";
> +    rev = "v${version}";
> +    sha256 = "sha256-D7wjJkdqqjjwwYEUZnNr7hFQK59wfTnaCLXCy+SK8Jo=";

```suggestion
    hash = "sha256-D7wjJkdqqjjwwYEUZnNr7hFQK59wfTnaCLXCy+SK8Jo=";
```
