From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 25 Nov 2020 19:30:44 +0000
Message-ID: <104889.rc530600345@nixpkgs.nixlore.dev>
In-Reply-To: <104889.patch.afc1994f43e2@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev> <104889.patch.afc1994f43e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#discussion_r530600345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zookeeper_mt/default.nix b/pkgs/development/libraries/zookeeper_mt/default.nix
> @@ -1,21 +1,64 @@
> [...]
>  
>    meta = with stdenv.lib; {
> -    homepage = "http://zookeeper.apache.org";
> +    homepage = "https://zookeeper.apache.org";
>      description = "Apache Zookeeper";
>      license = licenses.asl20;
> -    maintainers = [ maintainers.boothead ];
> +    maintainers = [ maintainers.boothead maintainers.ztzg ];

```suggestion
    maintainers = with maintainers; [ boothead ztzg ];
```
