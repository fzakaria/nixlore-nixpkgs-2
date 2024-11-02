From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-codeartifact-proxy: init at 0.5.1
Date: Sat, 02 Nov 2024 09:29:50 +0000
Message-ID: <228654.rc1826534123@nixpkgs.nixlore.dev>
In-Reply-To: <228654.patch.d0c8d73266c0@nixpkgs.nixlore.dev>
References: <228654@nixpkgs.nixlore.dev> <228654.patch.d0c8d73266c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228654#discussion_r1826534123
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix b/pkgs/by-name/aw/aws-codeartifact-proxy/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorHash = "sha256-3MO+mRCstXw0FfySiyMSs1vaao7kUYIyJB2gAp1IE48=";
> +
> +  meta = with lib; {
> +    description = "An AWS CodeArtifact proxy to allow unauthenticated read access";
> +    homepage = "https://github.com/sktan/aws-codeartifact-proxy";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lafrenierejm ];

```suggestion
  meta = {
    description = "AWS CodeArtifact proxy to allow unauthenticated read access";
    homepage = "https://github.com/sktan/aws-codeartifact-proxy";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ lafrenierejm ];
    mainProgram = "aws-codeartifact-proxy";
```
