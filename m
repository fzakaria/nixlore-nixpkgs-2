From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt-retrieval-plugin: init at unstable-2023-03-28
Date: Thu, 30 Mar 2023 20:30:05 +0000
Message-ID: <223955.rc1153756640@nixpkgs.nixlore.dev>
In-Reply-To: <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
References: <223955@nixpkgs.nixlore.dev> <223955.patch.d01dbc1d6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223955#discussion_r1153756640
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    regex
> +    blobfile
> +  ];
> +
> +  meta = with lib; {
> +    description = "tiktoken is a fast BPE tokeniser for use with OpenAI's models.";
> +    homepage = "https://github.com/openai/tiktoken";
> +    license = licenses.asl20;

I found a different license in the repository:
https://github.com/openai/tiktoken/blob/main/LICENSE
