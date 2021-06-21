From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duply: 2.3 -> 2.3.1
Date: Mon, 21 Jun 2021 07:38:18 +0000
Message-ID: <127635.rc655143431@nixpkgs.nixlore.dev>
In-Reply-To: <127635.patch.468d68d180c9@nixpkgs.nixlore.dev>
References: <127635@nixpkgs.nixlore.dev> <127635.patch.468d68d180c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127635#discussion_r655143431
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duply/default.nix b/pkgs/tools/backup/duply/default.nix
> @@ -4,11 +4,11 @@
> [...]
>    pname = "duply";
> -  version = "2.3";
> +  version = "2.3.1";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/project/ftplicity/duply%20%28simple%20duplicity%29/2.3.x/duply_${version}.tgz";
> -    sha256 = "sha256-I1KkblFnZVOCvcWEarGsSXnzlod2+yZ4okaTpckLFbE=";
> +    sha256 = "sha256:149hb9bk7hm5h3aqf19k37d0i2jf0viaqmpq2997i48qp3agji7h";

I haven't seen this "sha256:" form before. I see a bit of it in nixpkgs, but not as much as "sha256-" form (SRI) or the non-prefixed hash format. Why did you decide to change the form? Where is it documented?
