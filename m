From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] eiwd: init at 2.8-1
Date: Fri, 03 Nov 2023 06:23:25 +0000
Message-ID: <208844.rc1381196557@nixpkgs.nixlore.dev>
In-Reply-To: <208844.rc1381145460@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev> <208844.rc1381145460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844#discussion_r1381196557
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiwd/package.nix b/pkgs/by-name/ei/eiwd/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  outputs = [
> +    "out" "doc"
> +  ] ++ lib.optionals enableManpages [
> +    "man"
> +  ] ++ lib.optionals finalAttrs.doCheck [

Yes you can https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20finalAttrs.finalPackage.doCheck&type=code
