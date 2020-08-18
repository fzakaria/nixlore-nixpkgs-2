From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mozwire: init at 0.4.1
Date: Tue, 18 Aug 2020 23:17:00 +0000
Message-ID: <95754.rc472544800@nixpkgs.nixlore.dev>
In-Reply-To: <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
References: <95754@nixpkgs.nixlore.dev> <95754.patch.2e3621ae1bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95754#discussion_r472544800
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozwire/default.nix b/pkgs/tools/networking/mozwire/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoSha256 = "0b00j8vn1vvvphcyv8li7i73pq66sq6dr4wc1w4s3pppa151xr55";
> +  verifyCargoDeps = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "MozillaVPN configuration manager giving Linux, macOS users\
> +(among others), access to MozillaVPN.";
> +    homepage = https://github.com/NilsIrl/MozWire;

`homepage` should be in quotes per https://github.com/NixOS/rfcs/pull/45.

```suggestion
    homepage = "https://github.com/NilsIrl/MozWire";
```
