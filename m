From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basecamp: init at 2.3.8
Date: Sat, 08 Apr 2023 04:50:17 +0000
Message-ID: <225256.rc1161062398@nixpkgs.nixlore.dev>
In-Reply-To: <225256.patch.af7cecd655f5@nixpkgs.nixlore.dev>
References: <225256@nixpkgs.nixlore.dev> <225256.patch.af7cecd655f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225256#discussion_r1161062398
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/basecamp/default.nix b/pkgs/applications/misc/basecamp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    mkdir -p "$out/Applications/Basecamp 3.app"
> +    cp -R . "$out/Applications/Basecamp 3.app"
> +    mkdir "$out/bin"
> +    ln -s "$out/Applications/Basecamp 3.app/Contents/MacOS/Basecamp 3" "$out/bin/basecamp"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Refreshingly simple project management.";

```suggestion
    description = "Refreshingly simple project management";
```
