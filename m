From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 09 Sep 2021 10:03:19 +0000
Message-ID: <119110.c915944984@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-915944984
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need help. Error build peertube version 3.4.0:
```
Error: Optimization error [766.ac941f0cfaffb2b1a5e2.js]: Error: The service is no longer running
    at /build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1254:29
    at sendRequest (/build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:605:14)
    at start (/build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1252:9)
    at /build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1622:81
    at FSReqCallback.oncomplete (fs.js:180:23)

Error: Optimization error [main.735297d274e47b8393a7.js]: Error: The service is no longer running
    at /build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1254:29
    at sendRequest (/build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:605:14)
    at start (/build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1252:9)
    at /build/peertube-3.4.0/client/node_modules/esbuild/lib/main.js:1622:81
    at FSReqCallback.oncomplete (fs.js:180:23)


npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! peertube@3.4.0 build:client: `bash ./scripts/build/client.sh`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the peertube@3.4.0 build:client script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

builder for '/nix/store/mhq1wbjjdjm9filq4lh490i51ywml6ab-peertube-client-3.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ch0lk6v1lv4wc41f8mcfgi3m0y1lm7jx-peertube-3.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6i4qday6a3smjjxi5fcn2c9ja158lr9y-unit-peertube.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vinp7psk3cd50hc7jj87gl9pcdif90vv-user-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lmadd7a484hdkyyyl7xwf94cfyacffvf-users-groups.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v120n2ryv8xm7pq175jfi9p105ns8c7k-nixos-system-server-21.11.git.4f74b488d1c.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wrs26mkjcqi0il08g6gdr11bzj1a9b6p-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q23fk6vm5cas8fbl0s23mf6jal436cna-nixos-test-driver-peertube.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nh9hz58qr7g6yj2z9jdb3nyw7mx67pxd-vm-test-run-peertube.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nh9hz58qr7g6yj2z9jdb3nyw7mx67pxd-vm-test-run-peertube.drv' failed

```
