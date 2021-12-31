From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubiomes-viewer: init at 1.12.1
Date: Fri, 31 Dec 2021 12:30:23 +0000
Message-ID: <152918.rc776996422@nixpkgs.nixlore.dev>
In-Reply-To: <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
References: <152918@nixpkgs.nixlore.dev> <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152918#discussion_r776996422
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cubiomes-viewer/default.nix b/pkgs/applications/misc/cubiomes-viewer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  version = "1.12.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Cubitect";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-F0c6gMQKu35iBNRw+wpoxSUOhRUbPRKIXSNDDNZsfPE=";
> +    fetchSubmodules= true;

```suggestion
    fetchSubmodules = true;
```
