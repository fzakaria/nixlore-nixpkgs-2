From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 22:10:29 +0000
Message-ID: <214263.rc1095140051@nixpkgs.nixlore.dev>
In-Reply-To: <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev> <214263.patch.2d69e906812f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#discussion_r1095140051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -28,9 +28,13 @@ def __init__(self, manpage_urls: dict[str, str]):
>  
>      def add_section(self, id: Optional[str], chapters: list[str]) -> None:

Perhaps `chapters: list[str] → chapter_paths: list[Path]` now?
