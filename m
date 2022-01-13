From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixops: fix
Date: Thu, 13 Jan 2022 01:54:20 +0000
Message-ID: <154653.c1011661326@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653#issuecomment-1011661326
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed this PR and went ahead with https://github.com/NixOS/nixpkgs/pull/154715 which I think is a better solution anyway since it decouples NixOps from what goes on in `python2.pkgs` and prevents future breakage.
