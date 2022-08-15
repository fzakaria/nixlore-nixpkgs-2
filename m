From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivebox: use hash instead of sha256
Date: Mon, 15 Aug 2022 20:47:37 +0000
Message-ID: <186842.c1215775755@nixpkgs.nixlore.dev>
In-Reply-To: <186842@nixpkgs.nixlore.dev>
References: <186842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186842#issuecomment-1215775755
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/jrp96x8mpjphn4wrhidv2d98zy2ln4jq-python3.10-django-extensions-3.2.0.drv' failed with exit code 1;
>        last 10 log lines:
>        > removing build/bdist.linux-x86_64/wheel
>        > Finished executing setuptoolsBuildPhase
>        > installing
>        > Executing pipInstallPhase
>        > /build/source/dist /build/source
>        > Processing ./django_extensions-3.2.0-py3-none-any.whl
>        > ERROR: Could not find a version that satisfies the requirement Django>=3.2 (from django-extensions) (from versions: none)
>        > ERROR: No matching distribution found for Django>=3.2
>        >
>        > builder for '/nix/store/jrp96x8mpjphn4wrhidv2d98zy2ln4jq-python3.10-django-extensions-3.2.0.drv' failed with exit code 1
>        For full logs, run 'nix log /nix/store/jrp96x8mpjphn4wrhidv2d98zy2ln4jq-python3.10-django-extensions-3.2.0.drv'.
> error: 1 dependencies of derivation '/nix/store/k5f62hs8fgy2c4sb44a60pxa43d285ar-archivebox-0.6.2.drv' failed to build
> ```
This seems like another issue, but we don't have it on 22.05. So I would merge this first and  backport and maybe investigate later into this new issue
