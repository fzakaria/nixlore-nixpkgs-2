From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 9.4.0 -> 9.5.0
Date: Thu, 27 Apr 2023 18:38:00 +0000
Message-ID: <228493.c1526151848@nixpkgs.nixlore.dev>
In-Reply-To: <228493@nixpkgs.nixlore.dev>
References: <228493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228493#issuecomment-1526151848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The header issue has been fixed upstream in [python-pillow/Pillow#7069](https://github.com/python-pillow/Pillow/pull/7069).

Did you consider just fetching this commit instead?

---

This PR rebuilds a lot of packages which means we must target staging. Please follow the [contributing guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) to not potentially ping a lot of people.
