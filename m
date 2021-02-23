From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 10:58:20 +0000
Message-ID: <114090.c784115547@nixpkgs.nixlore.dev>
In-Reply-To: <114090@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#issuecomment-784115547
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @heroku-miraheze thanks for opening a PR

There are a couple things missing here

1. You need to add yourself to the `maintainer-list.nix` file before referring to `joaquinito2051` on line 39
2. You need to add a line to `all-packages.nix` before you can actually build the derivation
3. Your derivation is missing references such as `stdenv` and does not build so "Tested execution of all binary files" and "Tested compilation of all pkgs that depend on this change..." should not be checked off
4. There is no NixOS test here so please uncheck that
5. Your PR does not match `CONTRIBUTING.md` because:
  * Your file needs to be `nixpkgs-fmt`-ed
  * We put `pname` above `version`
  * We generally put smaller arrays on one line
  * You've now updated the PR name to the correct format but your commit needs to be the same

---

![image](https://user-images.githubusercontent.com/9866621/108834477-246c8c00-75c6-11eb-85cb-baba8edd7ee6.png)
