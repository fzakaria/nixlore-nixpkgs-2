From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourseAllPlugins: init discourse-ldap-auth
Date: Tue, 10 Aug 2021 22:39:30 +0000
Message-ID: <132475.r726901610@nixpkgs.nixlore.dev>
In-Reply-To: <132475@nixpkgs.nixlore.dev>
References: <132475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132475#pullrequestreview-726901610
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks! Installed the plugin with Discourse 2.8.0.beta4 on unstable. Didn't test logging in via LDAP but the plugins loads correctly, settings are present and the login form works.

Couldn't get it to build on my 21.05 branch though. Produces the error caused by the custom CSS. Looks like the patch isn't applied correctly there but I haven't looked further yet.

Reviewed-by: dpausp <dpausp@users.noreply.github.com>
