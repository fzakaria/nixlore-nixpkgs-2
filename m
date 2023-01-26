From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 18:18:33 +0000
Message-ID: <212684.rc1088194107@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088189276@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088189276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088194107
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
> @@ -344,56 +344,56 @@ def print_decl_def(header, locs):
> [...]
> 
> -print(f"""<?xml version="1.0" encoding="UTF-8"?>""")
> -if OTD_DOCUMENT_TYPE == 'appendix':
> -    print("""<appendix xmlns="http://docbook.org/ns/docbook" xml:id="appendix-configuration-options">""")
> -    print("""  <title>Configuration Options</title>""")
> -print(f"""<variablelist xmlns:xlink="http://www.w3.org/1999/xlink"
> -                        xmlns:nixos="tag:nixos.org"
> -                        xmlns="http://docbook.org/ns/docbook"

oh, yes. it'll be re-added later, but we'll fix this commit regardless to keep a working history.
