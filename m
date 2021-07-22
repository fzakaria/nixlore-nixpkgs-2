From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: init at 1.2.0
Date: Thu, 22 Jul 2021 19:33:54 +0000
Message-ID: <131103.rc675107236@nixpkgs.nixlore.dev>
In-Reply-To: <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
References: <131103@nixpkgs.nixlore.dev> <131103.patch.2849d97ee6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131103#discussion_r675107236
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Hurl is a command line tool that performs HTTP requests defined in a simple plain text format.";
> +    homepage = "https://hurl.dev/";
> +    maintainers = with maintainers; [ eonpatapon ];
> +    license = licenses.asl20;
> +  };
> +
> +}

```suggestion
  };
}
```
