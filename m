From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.requests-hawk: init at 1.0.1
Date: Sat, 26 Sep 2020 20:10:38 +0000
Message-ID: <98881.rc495491088@nixpkgs.nixlore.dev>
In-Reply-To: <98881.patch.6919039d750c@nixpkgs.nixlore.dev>
References: <98881@nixpkgs.nixlore.dev> <98881.patch.6919039d750c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98881#discussion_r495491088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-hawk/default.nix b/pkgs/development/python-modules/requests-hawk/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ mohawk requests ];
> +
> +  meta = with lib; {
> +    description = "Hawk authentication strategy for the requests python library.";
> +    homepage = "https://github.com/sam-washington/requests-hawk";
> +    license = licenses.asl20;
> +    maintainers = [ austinbutler ];

```suggestion
    maintainers = with maintainers; [ austinbutler ];
```
