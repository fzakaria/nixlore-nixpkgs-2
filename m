From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Mon, 13 Jun 2022 08:52:08 +0000
Message-ID: <173452.rc895480054@nixpkgs.nixlore.dev>
In-Reply-To: <173452.rc895470520@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.rc895470520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r895480054
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/nbb/deps.edn b/pkgs/development/interpreters/clojure/nbb/deps.edn
> @@ -0,0 +1,15 @@
> +
> +{
> + :deps {
> +        com.github.seancorfield/honeysql {:git/tag "v2.2.891" :git/sha "796c734"}

This is a bug and tracked upstream at https://clojure.atlassian.net/browse/TDEPS-223.

In case that makes you feel any better about doing the workaround :)
