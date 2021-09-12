From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntman: init at 1.2.16
Date: Sun, 12 Sep 2021 05:24:58 +0000
Message-ID: <137449.rc706763999@nixpkgs.nixlore.dev>
In-Reply-To: <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
References: <137449@nixpkgs.nixlore.dev> <137449.patch.1d8bdf5389d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137449#discussion_r706763999
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stuntman/default.nix b/pkgs/tools/networking/stuntman/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ./stuntestcode
> +  '';
> +  meta = with lib; {
> +    description = "STUNTMAN - an open source STUN server and client";
> +    homepage = "http://www.stunprotocol.org/";
> +    license = "Apache-2.0";
> +    maintainers = with maintainers; [ mattchrist ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
