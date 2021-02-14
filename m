From: "manojkarthick" <manojkarthick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqrs: init at 0.1.1
Date: Sun, 14 Feb 2021 20:06:41 +0000
Message-ID: <113138.rc575857631@nixpkgs.nixlore.dev>
In-Reply-To: <113138.rc575857329@nixpkgs.nixlore.dev>
References: <113138@nixpkgs.nixlore.dev> <113138.rc575857329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113138#discussion_r575857631
X-GitHub-Login: manojkarthick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pqrs/default.nix b/pkgs/development/tools/pqrs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  meta = with lib; {
> +    description = "CLI tool to inspect Parquet files";
> +    homepage = "https://github.com/manojkarthick/pqrs";
> +    license = with licenses; [ mit /* or */ asl20 ];
> +    maintainers = [ maintainers.manojkarthick ];
> +  };
> +
> +}

done 👍
