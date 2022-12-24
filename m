From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:15:54 +0000
Message-ID: <207420.rc1056715179@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.3f3607724fbe@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.3f3607724fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rest-registration/default.nix b/pkgs/development/python-modules/django-rest-registration/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "test_convert_html_to_text_fails"
> +    # This test is broken and was removed after 0.7.3. Remove this line once version > 0.7.3
> +    "test_coreapi_autoschema_success"
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "User-related REST API based on the awesome Django REST Framework";

```suggestion
    description = "User-related REST API based on the awesome Django REST Framework";
```
