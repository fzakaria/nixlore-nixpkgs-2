From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Wed, 18 Aug 2021 00:21:36 +0000
Message-ID: <108496.c900717937@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-900717937
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why? If the behavior is unchanged and we're just removing these now-redundant statements, that seems like due diligence to me, in line with other treewide cleanups.

Well, I understand that it were the maintainers that started adding the flag to make their derivations work and pass the tests. I just though we should let them see that everything works as expected by removing the flag.
