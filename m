From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convenient-test-manager: init at 1.2.1
Date: Thu, 19 Jan 2023 14:46:14 +0000
Message-ID: <208778.rc1081369886@nixpkgs.nixlore.dev>
In-Reply-To: <208778.patch.1bfe5dcdc92a@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev> <208778.patch.1bfe5dcdc92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778#discussion_r1081369886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convenient_test_manager/default.nix b/pkgs/development/tools/convenient_test_manager/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    exec = "${placeholder "out"}/bin/convenient_test_manager";
> +    icon = "convenient_test_manager";
> +    desktopName = "Convenient Test Manager";
> +    genericName = "Flutter test runner";
> +    categories = [ "Development" ];
> +  };
> +
> +  vendorHash = "sha256-0VZizwFlUfvrXLMn5iya2UMLcHhn5GtKaj2zekhqPS0=";

```suggestion
  vendorHash = "sha256-iR/U2vQQqj95j1XkgW3/u7DQzwQrNmho9M4yLvefb4A=";
```
