From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Tue, 25 Apr 2023 04:15:52 +0000
Message-ID: <228011.c1521132735@nixpkgs.nixlore.dev>
In-Reply-To: <228011@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#issuecomment-1521132735
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error leading up to the failed build:
```
these 6 derivations will be built:
  /nix/store/9sqrlv42q1s2dqp43d4ihza7al33q6mj-source.drv
  /nix/store/2wm8764w83mgp0pjxm1rjq3nlpd8x4hj-python3.11-djangorestframework-guardian2-0.5.0.drv
  /nix/store/3cvgbpzk5qj8j27k7w6lxnfjkh965clw-python3.10-djangorestframework-guardian2-0.5.0.drv
  /nix/store/6xr2wkilz7yxqbrp79iwjsqhl7x31nn5-python3.10-djangorestframework-guardian2-0.5.0.drv
  /nix/store/p42m37lylipf92q2h4l1acvxbj5bdra5-paperless-ngx-1.14.0.drv
  /nix/store/c47vw3sgl755i2za54a5caq2xw1swnc8-review-shell.drv
resolved derivation: '/nix/store/9sqrlv42q1s2dqp43d4ihza7al33q6mj-source.drv' -> '/nix/store/vlfj5ngm074z0nrs983qy0ihkbpsmlsm-source.drv'
source> building '/nix/store/vlfj5ngm074z0nrs983qy0ihkbpsmlsm-source.drv'
source>
source> trying https://github.com/johnthagen/django-rest-framework-guardian2/archive/0.5.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
error: builder for '/nix/store/vlfj5ngm074z0nrs983qy0ihkbpsmlsm-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/johnthagen/django-rest-framework-guardian2/archive/0.5.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/vlfj5ngm074z0nrs983qy0ihkbpsmlsm-source.drv'.
error: 1 dependencies of derivation '/nix/store/3cvgbpzk5qj8j27k7w6lxnfjkh965clw-python3.10-djangorestframework-guardian2-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xr2wkilz7yxqbrp79iwjsqhl7x31nn5-python3.10-djangorestframework-guardian2-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wm8764w83mgp0pjxm1rjq3nlpd8x4hj-python3.11-djangorestframework-guardian2-0.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p42m37lylipf92q2h4l1acvxbj5bdra5-paperless-ngx-1.14.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/c47vw3sgl755i2za54a5caq2xw1swnc8-review-shell.drv' failed to build
```
