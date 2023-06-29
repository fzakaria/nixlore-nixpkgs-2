From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: allow usage of advanced search feature
Date: Thu, 29 Jun 2023 12:04:57 +0000
Message-ID: <220325.rc1246529362@nixpkgs.nixlore.dev>
In-Reply-To: <220325.r1505149336@nixpkgs.nixlore.dev>
References: <220325@nixpkgs.nixlore.dev> <220325.r1505149336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220325#discussion_r1246529362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-worker/default.nix b/pkgs/applications/version-management/gitlab/gitlab-elasticsearch-worker/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ icu ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  meta = with lib; {
> +    description = "Indexes Git repositories into Elasticsearch for GitLab.";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.xanderio ];
> +    platforms = platforms.unix;

```suggestion
```
thats the default
