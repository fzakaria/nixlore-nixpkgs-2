From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle Docbook inclues in CommonMark
Date: Tue, 07 Sep 2021 15:21:37 +0000
Message-ID: <136987.rc703609893@nixpkgs.nixlore.dev>
In-Reply-To: <136987.rc703523983@nixpkgs.nixlore.dev>
References: <136987@nixpkgs.nixlore.dev> <136987.rc703523983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136987#discussion_r703609893
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml b/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml
> @@ -1,4 +1,4 @@
> -<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-writing-documentation">
> +<chapter xmlns="http://docbook.org/ns/docbook"  xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" xml:id="sec-writing-documentation">

The from_md xml files need to be updated whenever the script changes, and in this case xi:include is mentioned in the Markdown file, so this changed.
