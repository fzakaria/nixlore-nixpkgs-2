From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 02:11:45 +0000
Message-ID: <208983.rc1062048054@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061977770@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061977770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062048054
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.xml b/nixos/modules/i18n/input-method/default.xml
> @@ -60,8 +60,8 @@
> 
>  <programlisting>

not sure that's feasible. we'd have to parse the contents and match them against the current set of defined options, the latter part of which is going to be easy enough but the former? our best bet there may be to use rnix (we're already looking at using rust instead of python for markdown rendering because the kernel pulls it into every closure anyway)
