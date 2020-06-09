From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytalk: init at 3.3.0
Date: Tue, 09 Jun 2020 17:56:54 +0000
Message-ID: <89857.rc437615727@nixpkgs.nixlore.dev>
In-Reply-To: <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
References: <89857@nixpkgs.nixlore.dev> <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89857#discussion_r437615727
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ytalk/default.nix b/pkgs/applications/networking/instant-messengers/ytalk/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    url = "ftp://ftp.ourproject.org/pub/ytalk/${name}.tar.gz";
> +    sha256 = "1d3jhnj8rgzxyxjwfa22vh45qwzjvxw1qh8fz6b7nfkj3zvk9jvf";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = {
> +    homepage    = http://ytalk.ourproject.org;

```suggestion
    homepage = "http://ytalk.ourproject.org";
```
URLs should be quoted as per https://github.com/NixOS/rfcs/pull/45
