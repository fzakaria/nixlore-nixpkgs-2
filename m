From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Thu, 06 Apr 2023 08:54:52 +0000
Message-ID: <214952.c1498713830@nixpkgs.nixlore.dev>
In-Reply-To: <214952@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#issuecomment-1498713830
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package I maintain (`heroic`) added a `resolutions` field to its `package.json` in its last release, and it will not build on `master`, but it does with the changes from this PR.
