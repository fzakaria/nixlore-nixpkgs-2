From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nginx: update test script
Date: Sun, 02 Apr 2023 05:02:49 +0000
Message-ID: <211607.c1493224792@nixpkgs.nixlore.dev>
In-Reply-To: <211607@nixpkgs.nixlore.dev>
References: <211607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211607#issuecomment-1493224792
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
subtest: check ETag if serving Nix store paths
webserver: must succeed: curl -v http://localhost/index.html 2>&1 | sed -n -e "s/^< etag: *//ip"
(finished: must succeed: curl -v http://localhost/index.html 2>&1 | sed -n -e "s/^< etag: *//ip", in 0.08 seconds)
webserver: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html
webserver #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
webserver #                                  Dload  Upload   Total   Spent    Left  Speed
webserver #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
(finished: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html, in 0.05 seconds)
webserver: must succeed: /nix/store/gy620si66nhs7aw05mzqnp4xr9j215vq-nixos-system-webserver-23.05.git.05d711a1fe9/specialisation/etagSystem/bin/switch-to-configuration test >&2

```
