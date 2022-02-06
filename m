From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instaloader: init at 4.8.4
Date: Sun, 06 Feb 2022 16:13:07 +0000
Message-ID: <158127.rc800200996@nixpkgs.nixlore.dev>
In-Reply-To: <158127.patch.5677f501d798@nixpkgs.nixlore.dev>
References: <158127@nixpkgs.nixlore.dev> <158127.patch.5677f501d798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158127#discussion_r800200996
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/instaloader/default.nix b/pkgs/tools/misc/instaloader/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  disabled = pythonOlder "3.6";
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # No tests implemented
> +  doCheck = false;
> +  pythonImportsCheck = [ "requests" ];

```suggestion
  pythonImportsCheck = [ "instaloader" ];
```
