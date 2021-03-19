From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logstash: Use jre11 instead of unsupported jre15 default
Date: Fri, 19 Mar 2021 16:23:51 +0000
Message-ID: <116936.c802953918@nixpkgs.nixlore.dev>
In-Reply-To: <116936@nixpkgs.nixlore.dev>
References: <116936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116936#issuecomment-802953918
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116936` at 1427a8f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- logstash <https://gist.github.com/39b4acd43b02fa811507a16d131ceace> (logstash6)
- logstash6-oss <https://gist.github.com/f78ecabf9924c60fa4ed6c95d04f1e2c>
- logstash7 <https://gist.github.com/6817d48532db136751cacbebc58b0388>
- logstash7-oss <https://gist.github.com/f451824d99a74e9fc329542cb8c0f5fd>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/logstash/6.x.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/logstash/7.x.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 116936` at 1427a8f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- logstash <https://gist.github.com/32f903f699dd528997a0135c560ccd73> (logstash6)
- logstash6-oss <https://gist.github.com/b6312730014d4f5ad30ee3be01d47d36>
- logstash7 <https://gist.github.com/03ad6fece5b67e532e0ce216732dbcb4>
- logstash7-oss <https://gist.github.com/fb6739b421e3604927a5380bd8ed6112>

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/logstash/6.x.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/logstash/7.x.nix:32:3:
```
   |
32 |   buildInputs = [
   |   ^
```
