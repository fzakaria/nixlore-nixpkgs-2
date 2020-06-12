From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python packages for fake-useragent, scrapy-fake-useragent, scrapy-deltafetch, scrapy-splash
Date: Fri, 12 Jun 2020 00:49:59 +0000
Message-ID: <90071.rc439150417@nixpkgs.nixlore.dev>
In-Reply-To: <90071.patch.146270ce40aa@nixpkgs.nixlore.dev>
References: <90071@nixpkgs.nixlore.dev> <90071.patch.146270ce40aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90071#discussion_r439150417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fake-useragent/default.nix b/pkgs/development/python-modules/fake-useragent/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.1.11";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0dfz3bpmjmaxlhda6hfgsac7afb65pljibi8zkp9gc0ffn5rj161";
> +  };
> +
> +  buildInputs = [ six ];

```suggestion
  propagatedBuildInputs = [ six ];
```
