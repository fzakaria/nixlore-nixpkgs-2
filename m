From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix hip-config.cmake
Date: Mon, 12 Sep 2022 14:32:36 +0000
Message-ID: <190852.r1104254992@nixpkgs.nixlore.dev>
In-Reply-To: <190852@nixpkgs.nixlore.dev>
References: <190852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190852#pullrequestreview-1104254992
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

This LGTM but, before I merge, did you consider an approach that did not involve patches?

Why couldn't you use `substituteInPlace` during `postPatch` to replace, for example, `${_IMPORT_PREFIX}` with `placeholder "out"`?

I'm asking just because maintaining patches is more painful than simple substituteInPlace calls.

Reviewed-by: lovesegfault <lovesegfault@users.noreply.github.com>
