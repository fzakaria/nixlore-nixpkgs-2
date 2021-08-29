From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nhentai: init -> 0.4.16
Date: Sun, 29 Aug 2021 20:08:28 +0000
Message-ID: <136091.rc698064426@nixpkgs.nixlore.dev>
In-Reply-To: <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
References: <136091@nixpkgs.nixlore.dev> <136091.patch.2b9215487882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136091#discussion_r698064426
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +  propagatedBuildInputs = with python3Packages; [
> +    requests
> +    iso8601
> +    beautifulsoup4
> +    soupsieve
> +    tabulate
> +    tabulate

Duplicate

```suggestion
    tabulate
```
