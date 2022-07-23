From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vsmtp: init at 1.3.3
Date: Sat, 23 Jul 2022 11:11:21 +0000
Message-ID: <182552.rc928111225@nixpkgs.nixlore.dev>
In-Reply-To: <182552.patch.9a9427d9bf79@nixpkgs.nixlore.dev>
References: <182552@nixpkgs.nixlore.dev> <182552.patch.9a9427d9bf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182552#discussion_r928111225
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/vsmtp/default.nix b/pkgs/servers/mail/vsmtp/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ openssl gsasl ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = vsmtp; };
> +  };
> +
> +  meta = with lib; {
> +    description = "a next-gen mail transfer agent (MTA) written in Rust. Faster and Greener.";

```suggestion
    description = "A next-gen mail transfer agent (MTA) written in Rust. Faster and Greener.";
```
