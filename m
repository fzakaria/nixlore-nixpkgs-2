From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Sun, 03 Oct 2021 21:18:11 +0000
Message-ID: <140257.rc720908736@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r720908736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/ignore-LegalNoticeFilePlugin.patch b/pkgs/development/compilers/openjdk/ignore-LegalNoticeFilePlugin.patch
> @@ -0,0 +1,32 @@
> [...]
> +-                    entries.stream().filter(e -> e.linkedTarget() == null)
> +-                           .findAny();
> ++            // if (errorIfNotSameContent) {
> ++            //     // all legal notices of the same file name are expected
> ++            //     // to contain the same content
> ++            //     Optional<ResourcePoolEntry> ores =
> ++            //         entries.stream().filter(e -> e.linkedTarget() == null)
> ++            //                .findAny();

```suggestion
```

makes the patch shorter and easier to understand
