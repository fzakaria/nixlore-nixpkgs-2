From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Mon, 07 Oct 2024 18:51:57 +0000
Message-ID: <167076.rc1790720704@nixpkgs.nixlore.dev>
In-Reply-To: <167076.r2352700778@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.r2352700778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r1790720704
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tusd/default.nix b/pkgs/servers/tusd/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  passthru.tests.tusd = nixosTests.tusd;
> +
> +  meta = with lib; {
> +    description = "Reference server implementation in Go of tus: the open protocol for resumable file uploads";
> +    license = licenses.mit;
> +    homepage = "https://tus.io/";
> +    maintainers = with maintainers; [ nh2 ];

```suggestion
    maintainers = with maintainers; [ nh2 kalbasit ];
```
