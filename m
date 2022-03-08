From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 13:58:31 +0000
Message-ID: <161522.rc821687958@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671079@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821687958
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-dxvk-compat.patch b/pkgs/misc/dxvk/darwin-dxvk-compat.patch
> @@ -0,0 +1,35 @@
> +Source: https://github.com/marzent/dxvk/commit/65247afe2de5dd6b555b8fdd46dddcdc6325e1d6

> What speaks against using their tree as the src on Darwin?

The history in that repo is pretty messy, and it lags behind upstream sometimes. I had to go digging to find what was actually changed from upstream, so I could create the patch.

> Having a patch that might have to be rebased in future releases wouldn't be great for Linux users who wouldn't even have the means to test in case of an update.

I’m actively using DXVK on Darwin, so I don’t expect that to be an issue.
