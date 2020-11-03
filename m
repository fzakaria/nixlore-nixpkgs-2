From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Tue, 03 Nov 2020 22:43:04 +0000
Message-ID: <102664.rc516998583@nixpkgs.nixlore.dev>
In-Reply-To: <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev> <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#discussion_r516998583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-language-server/default.nix b/pkgs/development/tools/vala-language-server/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "vala-language-server";
> +  version = "0.48.1";
> +  repoName = pname;
> +
> +  src = fetchFromGitHub {
> +    owner = "benwaffle";
> +    repo = repoName;
> +    rev = version;

```suggestion
  src = fetchFromGitHub {
    owner = "benwaffle";
    repo = pname;
    rev = version;
```
