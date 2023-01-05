From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 03:11:47 +0000
Message-ID: <208983.rc1062075905@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061985883@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061985883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062075905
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

In pandoc markdown, you can add `{#module-services-emacs-querying-packages}` to the code block: https://pandoc.org/MANUAL.html#extension-fenced_code_attributes

But I am not sure if the DocBook and back conversion will preserve it.
