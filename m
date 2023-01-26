From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:58:54 +0000
Message-ID: <212684.rc1088333825@nixpkgs.nixlore.dev>
In-Reply-To: <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.patch.4e2e950ab11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088333825
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/docbook.py
> @@ -25,16 +25,26 @@ def make_xml_id(s: str) -> str:
>  class Deflist:
>      has_dd = False
>  
> +Heading = NamedTuple('Heading', [('tag', str),

Maybe something like `container_tag`?
