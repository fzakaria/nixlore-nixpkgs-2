From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Fri, 07 Jan 2022 01:50:35 +0000
Message-ID: <153788.rc779978384@nixpkgs.nixlore.dev>
In-Reply-To: <153788.rc779975121@nixpkgs.nixlore.dev>
References: <153788@nixpkgs.nixlore.dev> <153788.rc779975121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153788#discussion_r779978384
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +
> +  commonMeta = with lib; {
> +    description = "Distributed reliable key-value store for the most critical data of a distributed system";
> +    license = licenses.asl20;
> +    homepage = "https://etcd.io/";
> +    maintainers = with maintainers; [ offline zowoq endocrimes ];
> +    platforms = platforms.unix;

Cool 👍 - figured there was a historic nix reason, glad there isn't 😅
