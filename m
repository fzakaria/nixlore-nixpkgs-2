From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-audit: init at 1.0.0
Date: Sun, 24 Jan 2021 14:49:35 +0000
Message-ID: <110646.rc563303437@nixpkgs.nixlore.dev>
In-Reply-To: <110646.patch.c4081a163c5d@nixpkgs.nixlore.dev>
References: <110646@nixpkgs.nixlore.dev> <110646.patch.c4081a163c5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110646#discussion_r563303437
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/go-audit/default.nix b/pkgs/tools/system/go-audit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorSha256 = "11kb7xm82s0d8d06b2jknwn3dfh4i0a1dv0740y47vk62sf6f05i";
> +
> +  # Tests need network access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "An alternative to the auditd daemon";
> +    homepage = "https://github.com/slackhq/go-audit";

Currently, go-audit only supports Linux
```suggestion
    homepage = "https://github.com/slackhq/go-audit";
    platforms = platforms.linux;
```
besides that, LGTM
