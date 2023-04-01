From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nginx: update test script
Date: Sat, 01 Apr 2023 22:20:03 +0000
Message-ID: <211607.r1367951437@nixpkgs.nixlore.dev>
In-Reply-To: <211607@nixpkgs.nixlore.dev>
References: <211607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211607#pullrequestreview-1367951437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is related or not:


``` 
webserver: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html
webserver #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
webserver #                                  Dload  Upload   Total   Spent    Left  Speed
webserver #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
(finished: must succeed: curl -w '%{http_code}' --head --fail -H 'If-None-Match: "vw879gp4w2cx1z5lnhm6mvrc744g1xr9"' http://localhost/index.html, in 0.03 seconds)
Test "check ETag if serving Nix store paths" failed with error: ""
cleanup
kill machine (pid 8)
```
