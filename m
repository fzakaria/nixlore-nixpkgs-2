From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irccat: init at 0.4.8
Date: Sun, 27 Mar 2022 12:55:57 +0000
Message-ID: <165938.rc835903684@nixpkgs.nixlore.dev>
In-Reply-To: <165938.patch.1e77b8537a63@nixpkgs.nixlore.dev>
References: <165938@nixpkgs.nixlore.dev> <165938.patch.1e77b8537a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165938#discussion_r835903684
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/irccat/default.nix b/pkgs/servers/irc/irccat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "sha256-fr5x1usviJPbc4t5SpIVgV9Q6071XG8eYtyeyraddts=";
> +  };
> +
> +  vendorSha256 = "030hnkwh45yqppm96yy15j82skf7wmax5xkm7j5khr1l9lrz4591";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/irccloud/irccat";
> +    description = "cat to IRC";

You should probably change the description to something more descriptive, such as

`Lets you easily send events to IRC channels from scripts and other applications`
