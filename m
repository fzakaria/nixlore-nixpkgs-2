From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subjs: use sri hash
Date: Fri, 01 Sep 2023 07:36:47 +0000
Message-ID: <252666.r1606420636@nixpkgs.nixlore.dev>
In-Reply-To: <252666@nixpkgs.nixlore.dev>
References: <252666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252666#pullrequestreview-1606420636
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
nix hash to-sri --type "sha256" "01cip5rf35dnh3l325p03y6axyqdpf48ry4zcwiyd7hlfsglbk3j"
```
Gives
```
sha256-csxFn3YUnuYjZ5/4jIi7DfuujB/gFjHogLaV4XK5kQU=
```
---

```
nix hash to-sri --type "sha256" "1y01k8pvv7y9zb15wbk068cvkx0g83484jak2dvcvghqcf5j1fr1"
```
Gives
```
sha256-Ibsgi2MYvs12E1NJgshAD/S5GTJgLl7C+smfvS+aAfg=
```
---
LGTM

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
