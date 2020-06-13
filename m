From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuralcoref: init at 4.0
Date: Sat, 13 Jun 2020 21:44:40 +0000
Message-ID: <90252.rc439771679@nixpkgs.nixlore.dev>
In-Reply-To: <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
References: <90252@nixpkgs.nixlore.dev> <90252.patch.7775cfbf0f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90252#discussion_r439771679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neuralcoref/default.nix b/pkgs/development/python-modules/neuralcoref/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  #   ${python.interpreter} -m pytest spacy/tests --vectors --models --slow
> +  # '';
> +
> +  meta = with lib; {
> +    description = "Neuralcoref: Coreference Resolution in spaCy with Neural Networks";
> +    homepage = "https://github.com/huggingface/neuralcoref";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ conradmearns ];

Please create a separate commit that adds you to maintainers.nix. Look at https://github.com/NixOS/nixpkgs/commit/261912e07124bf8e72cca2049c2a66acc0288db7 as an example
```
maintainers: add <name>
```
