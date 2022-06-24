From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Fri, 24 Jun 2022 19:42:06 +0000
Message-ID: <177024.rc906360289@nixpkgs.nixlore.dev>
In-Reply-To: <177024.rc906356315@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev> <177024.rc906356315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#discussion_r906360289
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fast and configurable shell plugin manager";
> +    homepage = "https://github.com/rossmacarthur/sheldon";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ seqizz ];
> +    platforms = with platforms; (linux ++ darwin);

Pushed
