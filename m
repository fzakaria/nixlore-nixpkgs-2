From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Wed, 16 Dec 2020 20:09:20 +0000
Message-ID: <92339.rc544589912@nixpkgs.nixlore.dev>
In-Reply-To: <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r544589912
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +let
> +  listparser = python3.pkgs.buildPythonPackage rec {
> +    pname = "listparser";
> +    version = "0.18";
> +
> +    src = python3.pkgs.fetchPypi {
> +      inherit pname version;
> +      sha256 = "0hdqs1mmayw1r8yla43hgb4d9y3zqs5483vgf8j9ygczkd2wrq2b";

One issue might be that r-ryantm might not update files with multiple hashes in them.
