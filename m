From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Wed, 26 Apr 2023 22:13:49 +0000
Message-ID: <222981.rc1178447236@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1178447236
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,130 @@
> +# File sets {#sec-fileset}
> +
> +File sets efficiently represent a set of local files. File sets easily be created, combined and modified for complex behavior. All file set functionality is exposed under `lib.fileset`.

```suggestion
A file set efficiently represents a set of local files. All file set functionality is exposed under `lib.fileset`. Its purpose is to concisely express the creation, combination, and modification of file sets.
```

Use singular for the item you're describing. In the suggestion I'm trying to emphasize the elegance of the language of set theory while avoiding to sound academic.
