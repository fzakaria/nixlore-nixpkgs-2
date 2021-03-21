From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Sun, 21 Mar 2021 02:42:01 +0000
Message-ID: <97415.rc598210607@nixpkgs.nixlore.dev>
In-Reply-To: <97415.patch.decb45313390@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.patch.decb45313390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r598210607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit version;
> +    sha256 = "0b803dq6g13zypqplwi4bzdjmsdrxmvfiba9121wma51j83350kp";
> +  };
> +
> +  doCheck = false; # the tests require your GCP credentials
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    google_api_python_client

```suggestion
    google-api-python-client
```
