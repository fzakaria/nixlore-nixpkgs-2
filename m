From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 13:17:00 +0000
Message-ID: <208983.rc1065772979@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061985883@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061985883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065772979
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
> @@ -251,24 +251,19 @@ in
>     <para>
>      The list of available packages in the various ELPA repositories can be seen
>      with the following commands:
> -    <example xml:id="module-services-emacs-querying-packages">

Maybe we should embrace that we're using MyST and not Commonmark, and use a MyST parser?
