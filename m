From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmljson: init at 0.2.1
Date: Mon, 02 Nov 2020 10:14:54 +0000
Message-ID: <102440.rc515867897@nixpkgs.nixlore.dev>
In-Reply-To: <102440.rc515827027@nixpkgs.nixlore.dev>
References: <102440@nixpkgs.nixlore.dev> <102440.rc515827027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102440#discussion_r515867897
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmljson/default.nix b/pkgs/development/python-modules/xmljson/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  checkInputs = [
> +    lxml
> +  ];
> +  meta = with lib; {
> +    description = "Converts XML into dictionary structures and vice-versa";
> +    homepage = "https://github.com/sanand0/xmljson";
> +    license = with licenses; [ mit ];
> +    maintainers = [ maintainers.rakesh4g ];

>> maintainers = with maintainers; [ rakesh4g ];

This is done. Platforms not needed.
