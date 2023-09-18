From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Mon, 18 Sep 2023 11:48:11 +0000
Message-ID: <241692.c1723249734@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1723249734
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably not too often, as it would cause a full rebuild.

Right, but there’s stuff that could build now that’s broken. Aside from finding breakage, I’m assuming one of the other reasons for having a builder is to have a publicly visible way to see what builds or not to inform when to merge this.

Is as staging-next lands a good rule of thumb to avoid too many rebuilds?
