From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Mon, 11 Oct 2021 08:09:05 +0000
Message-ID: <130872.c939790551@nixpkgs.nixlore.dev>
In-Reply-To: <130872@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#issuecomment-939790551
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/98865 is a better approach. It turns out we don't update linux_testing regularly anyway, so ppl are probably better off choosing the version themselves.
If https://github.com/NixOS/nixpkgs/pull/98865 is merged, we should probably think about either removing the `linux_testing` attribute, or automatically updating it.
*edit*: well automatic updating won't work anyway, because some manual work is usually required around kernel configuration
