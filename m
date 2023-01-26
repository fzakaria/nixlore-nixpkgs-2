From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 16:09:40 +0000
Message-ID: <212684.rc1088052809@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1087630326@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1087630326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088052809
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
> @@ -23,15 +23,15 @@ file.
> [...]
>    };
>  }
>  ```
>  
>  -   `maintainers` contains a list of the module maintainers.
>  
> --   `doc` points to a valid DocBook file containing the module
> +-   `doc` points to a valid CommonMark file containing the module

oh, totally! and while at it we could also update that section to clarify that all markdown extensions are available for options
