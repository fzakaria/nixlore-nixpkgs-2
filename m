From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: Add the possibility of using local storage instead of S3
Date: Wed, 18 Oct 2023 22:38:28 +0000
Message-ID: <259254.rc1364644970@nixpkgs.nixlore.dev>
In-Reply-To: <259254.patch.be68df309d58@nixpkgs.nixlore.dev>
References: <259254@nixpkgs.nixlore.dev> <259254.patch.be68df309d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259254#discussion_r1364644970
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -294,6 +294,8 @@
>  
>  - DocBook option documentation is no longer supported, all module documentation now uses markdown.
>  
> +- `outline` can now be configured to use local filesystem storage instead of S3 storage.

```suggestion
- `services.outline` can now be configured to use local filesystem storage instead of S3 storage using [services.outline.storage.storageType](#opt-services.outline.storage.storageType).
```
