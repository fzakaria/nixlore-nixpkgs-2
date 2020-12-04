From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert Emacs documentation from XML DocBook to Commonmark
Date: Fri, 04 Dec 2020 00:33:18 +0000
Message-ID: <105300.rc535748130@nixpkgs.nixlore.dev>
In-Reply-To: <105300.patch.19973c189383@nixpkgs.nixlore.dev>
References: <105300@nixpkgs.nixlore.dev> <105300.patch.19973c189383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105300#discussion_r535748130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/emacs.section.md b/doc/builders/packages/emacs.section.md
> @@ -0,0 +1,119 @@
> +# Emacs {#sec-emacs}
> +
> +## Configuring Emacs

Looks like anchor is missing here. **Edit:** readded it in 4fd3b00f06a
