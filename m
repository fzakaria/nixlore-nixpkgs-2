From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:23:02 +0000
Message-ID: <212684.rc1088304390@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088299378@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088299378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088304390
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/meta-attributes.section.md b/nixos/doc/manual/development/meta-attributes.section.md
> @@ -23,15 +23,17 @@ file.
>  
>    meta = {
>      maintainers = with lib.maintainers; [ ericsagnes ];
> -    doc = ./default.xml;

module chapter xmls were indeed not checked. we regenerated them all recently when we translated all the xml files to md, and the divergence was minimal then.
