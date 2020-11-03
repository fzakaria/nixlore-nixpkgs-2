From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Tue, 03 Nov 2020 08:41:11 +0000
Message-ID: <100660.rc516498908@nixpkgs.nixlore.dev>
In-Reply-To: <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.patch.b9321adf1ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r516498908
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -0,0 +1,355 @@
> [...]
> +      {
> +        "artifactId": "maven-resources-plugin",
> +```
> +
> +This file is then given to the _buildMaven_ function, and it returns 2 attributes.
> +
> +**repo**:
> +    A Maven repository that is a symlink farm of all the dependencies found in the _project-info.json_

```suggestion
    A Maven repository that is a symlink farm of all the dependencies found in the `project-info.json`
```
