From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flottbot: init at 0.11.0
Date: Mon, 15 May 2023 09:58:36 +0000
Message-ID: <229444.rc1193611953@nixpkgs.nixlore.dev>
In-Reply-To: <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev> <229444.patch.1f7b9b5cf3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444#discussion_r1193611953
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "A chatbot framework written in Go";
> +    homepage = "https://github.com/target/flottbot";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bryanhonof ];
> +    platforms = platforms.unix;

Why are you limiting it to unix?
