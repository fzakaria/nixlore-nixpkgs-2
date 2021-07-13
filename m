From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] func: init at 3.0.3568
Date: Tue, 13 Jul 2021 21:41:31 +0000
Message-ID: <130069.r705672141@nixpkgs.nixlore.dev>
In-Reply-To: <130069@nixpkgs.nixlore.dev>
References: <130069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130069#pullrequestreview-705672141
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@jshcmpbll `func` additional looks good to me 🙂 

> I ran nixpkgs-fmt on pkgs/top-level/all-packages.nix
>
> I'm okay with dropping this and leaving the formatting as is but I think we should make the format consistent and I think this is the best method..

Dont have strong feelings about this either way but checkout: https://github.com/NixOS/nixpkgs/issues/120832 This might be a bit disruptive for PRs still in progress since its touching so many lines (something else to consider). At the very least, I would leave the reformat for `all-packages.nix` as a separate commit outside of the `func: init` commit.

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
