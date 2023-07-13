From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:48:11 +0000
Message-ID: <237439.rc1262991438@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262991438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/named-hierarchy-files.nix b/pkgs/top-level/named-hierarchy-files.nix
> @@ -0,0 +1,108 @@
> +/*
> +Internal Nixpkgs file, it may be removed or changed at any point without warning

```suggestion
Internal Nixpkgs file -- like most files, it may be removed or changed at any point without warning
```

I think we should say that only file paths that are used in documentation are considered public interfaces that we try to keep stable. There's no way we're going to put this in almost every file.
I give this a pass only because it's next to `top-level/default.nix` which is a public interface.
