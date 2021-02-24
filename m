From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Wed, 24 Feb 2021 23:32:45 +0000
Message-ID: <114162.c785463493@nixpkgs.nixlore.dev>
In-Reply-To: <114162@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#issuecomment-785463493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/pzbc2k6gj2475lvznmish42nbbisyaz6-workspacesclient_3.1.0.813_amd64.deb.drv' failed with exit code 1; last 7 log lines:

  trying https://d3nt0h4h6pmmc4.cloudfront.net/ubuntu/dists/bionic/main/binary-amd64/workspacesclient_3.1.0.813_amd64.deb
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 403
  error: cannot download workspacesclient_3.1.0.813_amd64.deb from any mirror
cannot build derivation '/nix/store/j207ahc2fg1sj5kbgadi7iw3sy94lzlk-aws-workspaces-3.1.0.813.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/chrfni1bidmw8h4zajr1fimy1jmj0bkb-review-shell.drv': 1 dependencies couldn't be built
```
