From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Tue, 10 Jan 2023 15:03:52 +0000
Message-ID: <208983.rc1065894848@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061985883@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061985883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1065894848
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
> @@ -251,24 +251,19 @@ in
>     <para>
>      The list of available packages in the various ELPA repositories can be seen
>      with the following commands:
> -    <example xml:id="module-services-emacs-querying-packages">

myst-parser apparently uses https://markdown-it-py.readthedocs.io/, which is one of the candidates for replacing mistune that we're planning to look at.
