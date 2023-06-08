From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-leaflet: init at 0.29.0
Date: Thu, 08 Jun 2023 06:39:43 +0000
Message-ID: <236107.rc1222524538@nixpkgs.nixlore.dev>
In-Reply-To: <236107.patch.7d5ddf8b1d12@nixpkgs.nixlore.dev>
References: <236107@nixpkgs.nixlore.dev> <236107.patch.7d5ddf8b1d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236107#discussion_r1222524538
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # The tests seem to be impure.
> +  # They are throwing a error about unset configs:
> +  # > django.core.exceptions.ImproperlyConfigured: Requested setting LEAFLET_CONFIG, but settings are not configured. You must either define the environment variable DJANGO_SETTINGS_MODULE or call settings.configure() before accessing settings.
> +  doCheck = false;
> +
> +  meta = with pkgs.lib; {
> +    description = "allows you to use Leaflet in your Django projects";

```suggestion
    description = "Allows you to use Leaflet in your Django projects";
```

see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
