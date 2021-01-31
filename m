From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: mark as insecure
Date: Sun, 31 Jan 2021 07:06:20 +0000
Message-ID: <111319.r579860699@nixpkgs.nixlore.dev>
In-Reply-To: <111319@nixpkgs.nixlore.dev>
References: <111319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111319#pullrequestreview-579860699
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

It is used by `gitin` and `gitaly`. I'm not sure the latest `gitaly` 13.8.1 works with newer `libgit`.

Reviewed-by: taku0 <taku0@users.noreply.github.com>
