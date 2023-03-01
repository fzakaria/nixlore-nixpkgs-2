From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openaiauth: init at 0.3.2
Date: Wed, 01 Mar 2023 08:08:55 +0000
Message-ID: <217725.rc1121314102@nixpkgs.nixlore.dev>
In-Reply-To: <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
References: <217725@nixpkgs.nixlore.dev> <217725.patch.6a1da3b21ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217725#discussion_r1121314102
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openaiauth/default.nix b/pkgs/development/python-modules/openaiauth/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  meta = with lib; {
> +    description = "A Python library for authenticating with the OpenAI API.";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ realsnick ];
> +    homepage = "https://github.com/openai/openai-python/tree/master/openai/auth";

```suggestion
    homepage = "https://github.com/acheong08/OpenAIAuth";
```

The original link 404s for me, pypi says this link was correct.
