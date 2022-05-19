From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: remove
Date: Thu, 19 May 2022 04:01:44 +0000
Message-ID: <173571.c1131176394@nixpkgs.nixlore.dev>
In-Reply-To: <173571@nixpkgs.nixlore.dev>
References: <173571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173571#issuecomment-1131176394
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release doesn't state that noisetorch is deprecated. And the keys only affect the official releases.

I think it's better to leave it. If we really want to be sure, we could set `meta.insecure` to true, that way we leave the decision to the user.
