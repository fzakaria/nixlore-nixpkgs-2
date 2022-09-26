From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Mon, 26 Sep 2022 14:57:05 +0000
Message-ID: <192781.r1120384377@nixpkgs.nixlore.dev>
In-Reply-To: <192781@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#pullrequestreview-1120384377
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For both packages:

- Remove `doCheck = true`, it is implicitly the case for python builds.
- Use `disabledTestPaths`, which is provided by `pytestCheckHook`
