From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Thu, 21 Jan 2021 18:42:11 +0000
Message-ID: <110375.rc562113584@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.65ea0f1482dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562113584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convco/default.nix b/pkgs/development/tools/convco/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0fqq6irbq1aikhhw08gc9kp0vbk2aminfbvwdlm58cvywyq91bn4";
> +  };
> +
> +  cargoSha256 = "0jklhv6rxlw0r10yhiiih36x9yf6f1i1255lcz1pfvzw8za8qmfd";
> +
> +  nativeBuildInputs = [ openssl perl pkg-config ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
