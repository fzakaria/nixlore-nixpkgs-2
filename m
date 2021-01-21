From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-hcl: init at 2020-09-07
Date: Thu, 21 Jan 2021 23:44:43 +0000
Message-ID: <110390.c765012736@nixpkgs.nixlore.dev>
In-Reply-To: <110390@nixpkgs.nixlore.dev>
References: <110390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110390#issuecomment-765012736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a little bit unfortunate that the upstream repos don't work with tags for the releases.

That is a generally problem in the vim ecosystem and nothing nixpkgs can solve alone.

> If you have the resources, filing upstream issues for this lack of tags might be worthwhile.

That would be about 687 vim plugins to create for. Plug does not even have support for git tags.

> That way it's not only slightly more effort for us to keep nixpkgs up to date, but also from a security perspective it's less clear that these are the actual blessed releases

That is a general problem with GitHub. It might be worth it to look into ways to prevent those fetches completely in nixpkgs.
