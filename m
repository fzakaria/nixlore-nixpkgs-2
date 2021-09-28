From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Tue, 28 Sep 2021 08:54:08 +0000
Message-ID: <139294.rc717367105@nixpkgs.nixlore.dev>
In-Reply-To: <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.patch.4de6574fb8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r717367105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/writable-passwd-is-ok.patch b/pkgs/applications/science/logic/kissat/writable-passwd-is-ok.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -92,8 +92,8 @@ do { \
> +   WRITABLE (true, "../test/file/non-existing");
> +   WRITABLE (false, "/kissat-test-file-writable");
> +   WRITABLE (false, "non-existing-directory/file-in-non-existing-directory");
> +-  if (kissat_file_exists ("/etc/passwd"))
> +-    WRITABLE (false, "/etc/passwd");
> ++//  if (kissat_file_exists ("/etc/passwd"))
> ++//    WRITABLE (false, "/etc/passwd");

```suggestion
```
