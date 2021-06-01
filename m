From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdl: init at unstable-2021-05-06
Date: Tue, 01 Jun 2021 14:09:59 +0000
Message-ID: <125188.rc643139351@nixpkgs.nixlore.dev>
In-Reply-To: <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
References: <125188@nixpkgs.nixlore.dev> <125188.patch.3e7a90626e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125188#discussion_r643139351
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 ./qdl $out/bin/qdl
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage    = "https://github.com/andersson/qdl";
> +    description = "A tool to flash images to Qualcomm devices.";

```suggestion
    description = "Tool for flashing images to Qualcomm devices";
```
See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description .
