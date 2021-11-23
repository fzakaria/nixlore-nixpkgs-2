From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Tue, 23 Nov 2021 23:05:43 +0000
Message-ID: <147189.rc755569447@nixpkgs.nixlore.dev>
In-Reply-To: <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r755569447
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +  propagatedBuildInputs = [ pexpect pyyaml openssh ];
> +  meta = with lib; {
> +    description = "Bring your favorite shell wherever you go through the ssh";
> +    homepage = "https://github.com/xxh/xxh";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.pasqui23 ];
> +    platforms = platforms.all;

```suggestion
```
Set by python
