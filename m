From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: switch to pull_request_target
Date: Wed, 28 Apr 2021 08:47:04 +0000
Message-ID: <120959.c828273813@nixpkgs.nixlore.dev>
In-Reply-To: <120959@nixpkgs.nixlore.dev>
References: <120959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120959#issuecomment-828273813
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`editorconfig-checker -disable-indentation` on master reports 89 errors, mostly in perl/python/shell scripts that probably haven't been touched by anyone in ages.
