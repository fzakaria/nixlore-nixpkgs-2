From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Mon, 02 Oct 2023 23:01:30 +0000
Message-ID: <258341.rc1343241077@nixpkgs.nixlore.dev>
In-Reply-To: <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev> <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#discussion_r1343241077
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --replace "/opt/Bruno/bruno" "$out/bin/bruno"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open-source IDE For exploring and testing APIs.";
> +    homepage = "https://www.usebruno.com";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [water-sucks];

Add me as maintainer too (lucasew)
