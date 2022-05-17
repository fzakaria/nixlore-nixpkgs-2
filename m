From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tuxfetch: init at 0.1.0
Date: Tue, 17 May 2022 14:49:27 +0000
Message-ID: <173307.rc874919190@nixpkgs.nixlore.dev>
In-Reply-To: <173307@nixpkgs.nixlore.dev>
References: <173307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173307#discussion_r874919190
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tuxfetch/default.nix b/pkgs/tools/misc/tuxfetch/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoSha256 = "161nhazif24f7m555khmdvp9as2kndd47aisi8nbdwx91advyzkf";
> +
> +  meta = with lib; {
> +    description = " A command-line system information tool written in rust";
> +    homepage = "https://github.com/wiredhikari/tuxfetch";
> +    license = licenses.unlicense;

The [LICENSE](https://github.com/wiredhikari/tuxfetch/blob/main/LICENSE) file says GPLv3.

```suggestion
    license = licenses.gpl3Only;
```
