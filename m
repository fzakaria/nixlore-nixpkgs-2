From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _1password-gui is out of date on 20.09 (no longer functions as a result)
Date: Fri, 11 Dec 2020 21:20:10 +0000
Message-ID: <106684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106684
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:
nixos._1password-gui (1password)
nixpkgs._1password-gui (1password)

current version: "0.8.4"
desired version: "0.9.7"

###### Notify maintainers

maintainers:
@danieldk
@timstott

###### Note for maintainers

It seems that the packaged version on NixOS 20.09 no longer functions due to no longer being supported. This means it's essentially broken for users on 20.09.

I'm not sure the process to go about updating something in 20.09, but it seems like this could be viewed as a bug rather than simply being out of date as the software is unusable as a result of the older version.
```
INFO  2020-12-11T13:16:45.503 ThreadId(9) [op_app::operations::app_channel] App::new(<redacted>/<redacted>, Some(<redacted>))
(node:14896) UnhandledPromiseRejectionWarning: {"error":"AppExpired","humanReadableLabel":null}
(node:14896) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). (rejection id: 1)
(node:14896) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
```
![Screenshot from 2020-12-11 13 16 53](https://user-images.githubusercontent.com/6754950/101955814-5a979380-3bb3-11eb-827b-5b65335e44cf.png)

It does seem the package was updated on master here: https://github.com/NixOS/nixpkgs/pull/106426

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106684
