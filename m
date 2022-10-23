From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dialect: 2.0.2 -> 2.1.1
Date: Sun, 23 Oct 2022 01:19:28 +0000
Message-ID: <197230.c1287969451@nixpkgs.nixlore.dev>
In-Reply-To: <197230@nixpkgs.nixlore.dev>
References: <197230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197230#issuecomment-1287969451
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So please add
> 
> ```nix
>   passthru = {
>     updateScript = nix-update-script {
>       attrPath = pname;
>     };
>   };
> ```

Done.
