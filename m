From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 00:12:36 +0000
Message-ID: <208983.rc1061985883@nixpkgs.nixlore.dev>
In-Reply-To: <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.patch.53fc887582fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1061985883
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
> @@ -251,24 +251,19 @@ in
>     <para>
>      The list of available packages in the various ELPA repositories can be seen
>      with the following commands:
> -    <example xml:id="module-services-emacs-querying-packages">

The `id`s are also useful for linking people to appropriate section (e.g. when someone asks about it on Matrix), not just for TOC.
