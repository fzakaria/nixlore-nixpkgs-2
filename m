From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 18:09:18 +0000
Message-ID: <100660.rc506643408@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506643408
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +│       │   ├── classworlds-1.1.pom
> +│       │   ├── classworlds-1.1.pom.sha1
> +│       │   └── _remote.repositories
> +```
> +
> +If your package uses SNAPSHOT dependencies or version ranges; there is a strong likelihood that over-time your output hash will change.
> +
> +## buildMaven

```suggestion
## buildMaven with NixOS/mvn2nix-maven-plugin
```
