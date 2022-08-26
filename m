From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastddsgen: init at 2.2.0
Date: Fri, 26 Aug 2022 10:33:34 +0000
Message-ID: <186326.rc955907422@nixpkgs.nixlore.dev>
In-Reply-To: <186326.patch.1c84dfc1d3c2@nixpkgs.nixlore.dev>
References: <186326@nixpkgs.nixlore.dev> <186326.patch.1c84dfc1d3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186326#discussion_r955907422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fastddsgen/default.nix b/pkgs/development/tools/fastddsgen/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      eProsima Fast DDS C++ or Python source code using the data types
> +      defined in an IDL (Interface Definition Language) file. This
> +      generated source code can be used in any Fast DDS application in
> +      order to define the data type of a topic, which will later be
> +      used to publish or subscribe.
> +    '';
> +    maintainers = with maintainers; [ wentasah ];
> +    platforms = platforms.all;

That's wrong. It is at most openjdk8.meta.platforms.
