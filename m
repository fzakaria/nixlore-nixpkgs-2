From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Wed, 19 Oct 2022 13:51:21 +0000
Message-ID: <191974.c1284051788@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1284051788
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff itself LGTM. I'm still not sure if this approach is general enough since there are maybe more SUID wrappers. Would be better to also have reviews from others.

cc @asymmetric @symphorien
