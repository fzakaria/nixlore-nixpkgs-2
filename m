From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jless: init at 0.7.1
Date: Thu, 10 Feb 2022 00:44:27 +0000
Message-ID: <158834.rc803209504@nixpkgs.nixlore.dev>
In-Reply-To: <158834.rc803205556@nixpkgs.nixlore.dev>
References: <158834@nixpkgs.nixlore.dev> <158834.rc803205556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158834#discussion_r803209504
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A command-line pager for JSON data.";
> +    homepage = "https://github.com/PaulJuliusMartinez/jless";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jfchevrette ];
> +    mainProgram = "jless";

Removed. I read a bit more on meta.mainProgram and I understand it better now. Thanks for pointing it out!
