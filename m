From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: add legacy fs version 2022-10-24T18-35-07Z
Date: Fri, 16 Dec 2022 10:23:59 +0000
Message-ID: <206376.rc1050585564@nixpkgs.nixlore.dev>
In-Reply-To: <206376.patch.290d036beeb7@nixpkgs.nixlore.dev>
References: <206376@nixpkgs.nixlore.dev> <206376.patch.290d036beeb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206376#discussion_r1050585564
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
> @@ -75,6 +75,26 @@
> [...]
> +          <link xlink:href="https://min.io/docs/minio/windows/operations/install-deploy-manage/migrate-fs-gateway.html">instructions
> +          how to manually convert the node</link>. To facilitate this
> +          migration we keep around the last version that still suports
> +          the old filesystem backend as
> +          <literal>minio_legacy_fs</literal>. Use it via
> +          <literal>services.minio.package = minio_legacy_fs;</literal>
> +          to export your data before switching to the new version. See
> +          the correspongin <link xlink:href="">issue</link>

```suggestion
          the corresponding <link xlink:href="">issue</link>
```
