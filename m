From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intensity-normalization: init at 2.0.1
Date: Sun, 05 Sep 2021 08:38:35 +0000
Message-ID: <136487.rc702389366@nixpkgs.nixlore.dev>
In-Reply-To: <136487.patch.4c3d4d963b2e@nixpkgs.nixlore.dev>
References: <136487@nixpkgs.nixlore.dev> <136487.patch.4c3d4d963b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136487#discussion_r702389366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/jcreinhold/intensity-normalization";
> +    description = "MRI intensity normalization tools";
> +    maintainers = with maintainers; [ bcdarwin ];
> +    license = licenses.asl20;
> +  };
> +
> +}

```suggestion
  };
}
```
