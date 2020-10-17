From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 07:19:59 +0000
Message-ID: <100660.rc506848648@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506848648
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +    "classifier": "",
> +    "extension": "jar",
> +    "dependencies": [
> +      {
> +        "artifactId": "maven-resources-plugin",
> +```
> +
> +This file is then given to the _buildMaven_ function, and it returns 3 properties.

```suggestion
This file is then given to the _buildMaven_ function, and it returns 3 attributes.
```
