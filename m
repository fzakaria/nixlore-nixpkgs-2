From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Thu, 26 Aug 2021 15:34:52 +0000
Message-ID: <135489.rc696748191@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r696748191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    requests
> +    iso8601
> +    beautifulsoup4
> +    soupsieve
> +    tabulate
> +    future
> +  ];

```suggestion
  ];

```
