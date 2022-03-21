From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitbucket-cli: remove or use fork
Date: Mon, 21 Mar 2022 12:27:53 +0000
Message-ID: <165101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165101
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitbucket-cli on pypi has not been updated [since 2015](https://pypi.org/project/bitbucket-cli/#history) and depends on python2. It also seems it [no longer uses a functioning API](https://bitbucket.org/zhemao/bitbucket-cli/issues/34/api-no-longer-supported). This package can either be removed or we can use a [fork](https://bitbucket.org/gneel/bitbucket-cli/src/master) which supports the newer bitbucket API and python3. Thoughts?

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: bitbucket-cli

current version: 0.5.1
desired version: -

###### Notify maintainers

maintainers: @refnil

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165101
