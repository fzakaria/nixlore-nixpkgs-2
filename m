From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/applications: switch to fetchFromGitHub part 1
Date: Tue, 02 Nov 2021 14:37:27 +0000
Message-ID: <144241.rc741127092@nixpkgs.nixlore.dev>
In-Reply-To: <144241.patch.e4726e19e708@nixpkgs.nixlore.dev>
References: <144241@nixpkgs.nixlore.dev> <144241.patch.e4726e19e708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144241#discussion_r741127092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitinspector/default.nix b/pkgs/applications/version-management/gitinspector/default.nix
> @@ -1,13 +1,15 @@
> [...]
> -    url = "https://github.com/ejwa/gitinspector/archive/v${version}.tar.gz";
> -    sha256 = "1pfsw6xldm6jigs3nhysvqaxk8a0zf8zczgfkrp920as9sya3c7m";
> +  src = fetchFromGitHub {
> +    owner = "ejwa";
> +    repo = "gitinspector";
> +    rev = "v${version}";
> +    sha256 = "sha256-9bChvE5aAZFunu599pH7QKHZFd7aQzv0i9LURrvh2t0=";
>      name = "${pname}-${version}" + "-src";

```suggestion
```
