From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastddsgen: init at 2.2.0
Date: Fri, 26 Aug 2022 10:48:40 +0000
Message-ID: <186326.rc955918363@nixpkgs.nixlore.dev>
In-Reply-To: <186326.rc955907422@nixpkgs.nixlore.dev>
References: <186326@nixpkgs.nixlore.dev> <186326.rc955907422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186326#discussion_r955918363
X-GitHub-Login: wentasah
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

Updated.
