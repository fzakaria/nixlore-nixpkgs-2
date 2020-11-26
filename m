From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 12:30:50 +0000
Message-ID: <104908.rc530997068@nixpkgs.nixlore.dev>
In-Reply-To: <104908.rc530972678@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.rc530972678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530997068
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +, p7zip
> +, lhasa
> +, mupdf
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "mcomix3";
> +  version = "20201123";

Okay, everybody is telling me something different about what the version should be. So far, I had `1.2.1+git20201123`, `v1.2.1+git<commit>`, `20201123` your `unstable-2020-11-23`. I'll take yours, because you provided a manual link.
