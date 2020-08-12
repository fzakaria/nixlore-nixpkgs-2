From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Wed, 12 Aug 2020 22:59:00 +0000
Message-ID: <94820.rc469592964@nixpkgs.nixlore.dev>
In-Reply-To: <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev> <94820.patch.0fda71ac82cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#discussion_r469592964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1pln4sw9phiz6ywn0p0mnxwwrbrpqx8f6n5mqnrp8g59dq9g0ww1";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
