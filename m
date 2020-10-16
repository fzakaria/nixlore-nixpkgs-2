From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 16 Oct 2020 18:20:55 +0000
Message-ID: <100660.rc506649249@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506649249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,191 @@
> [...]
> +│       │   └── _remote.repositories
> +```
> +
> +If your package uses SNAPSHOT dependencies or version ranges; there is a strong likelihood that over-time your output hash will change.
> +
> +## buildMaven
> +
> +> ⚠️ Although _buildMaven_ is the "blessed" way within nixpkgs, it hasn't seen much activity in quite a while.

If it picks up momentum this note may linger for quite a while. It'd be more helpful to tell the reader why they may not be able to use it and what could be done about it. On the other hand you've done your research, so putting a date in it also solves it afaic.

```suggestion
> ⚠️ Although _buildMaven_ is the "blessed" way within nixpkgs. As of 2020, it hasn't seen much activity in quite a while.
```
