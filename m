From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrs: init at 1.0.3
Date: Wed, 04 Jan 2023 09:34:36 +0000
Message-ID: <208610.rc1061291090@nixpkgs.nixlore.dev>
In-Reply-To: <208610.patch.02071645ac9f@nixpkgs.nixlore.dev>
References: <208610@nixpkgs.nixlore.dev> <208610.patch.02071645ac9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208610#discussion_r1061291090
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysrs/default.nix b/pkgs/development/python-modules/pysrs/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  preCheck = ''
> +    rm -v testd.py testSRS.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python SRS (Sender Rewriting Scheme) library";
> +    homepage = "https://pypi.org/project/pysrs/";

```suggestion
    homepage = "https://github.com/sdgathman/pysrs";
    changelog = "https://github.com/sdgathman/pysrs/blob/pysrs-${version}/CHANGES";
```
