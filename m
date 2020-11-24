From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumpver: init at 2020.1107 + python.pkgs.lexid
Date: Tue, 24 Nov 2020 15:35:42 +0000
Message-ID: <104761.rc529645616@nixpkgs.nixlore.dev>
In-Reply-To: <104761@nixpkgs.nixlore.dev>
References: <104761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104761#discussion_r529645616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pycalver/default.nix b/pkgs/applications/version-management/pycalver/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Bump version numbers in project files";
> +    homepage = "https://pypi.org/project/pycalver/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kfollesdal ];
> +  };
> +}

```suggestion
}

```

Missing final new line.
