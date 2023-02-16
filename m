From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuckr: init at 0.7.0
Date: Thu, 16 Feb 2023 02:35:16 +0000
Message-ID: <216544.rc1107944342@nixpkgs.nixlore.dev>
In-Reply-To: <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
References: <216544@nixpkgs.nixlore.dev> <216544.patch.6657a4d538a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216544#discussion_r1107944342
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuckr/default.nix b/pkgs/applications/misc/tuckr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  doCheck = false; # test result: FAILED. 5 passed; 3 failed;
> +
> +  meta = with lib; {
> +    description = "A super powered replacement for GNU Stow";
> +    homepage = "https://github.com/RaphGL/Tuckr";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

```suggestion
```

Rust does not run on all platforms. So just ignore it (except when the upstream is more restrictive, like "it runs only in Linux").
