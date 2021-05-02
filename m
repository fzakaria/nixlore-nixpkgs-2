From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Sun, 02 May 2021 13:53:00 +0000
Message-ID: <121151.c830813096@nixpkgs.nixlore.dev>
In-Reply-To: <121151@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#issuecomment-830813096
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I have just fixed vendoring on the `master` branch: https://github.com/deltachat/deltachat-core-rust/pull/2410

Could you try commit https://github.com/deltachat/deltachat-core-rust/commit/8e9d8ae1ec3e99f829b5a05ce002b23ae3518d16 without any patches?

If this works, I think it's easier to wait until the next release, it will be made after https://github.com/deltachat/deltachat-core-rust/pull/2384 is merged.
