From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:16:06 +0000
Message-ID: <100660.rc510152124@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510152124
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +│           └── backport-util-concurrent-3.1.pom.sha1
> +├── classworlds
> +│   └── classworlds
> +│       ├── 1.1
> +│       │   ├── classworlds-1.1.jar
> +```
> +
> +If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over-time your output hash will change since the resolved dependencies may change.

```suggestion
If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over-time your output hash will change since the resolved dependencies may change. Hence this method is less recommended then using `buildMaven`.
```
