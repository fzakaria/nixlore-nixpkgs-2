From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Thu, 23 Mar 2023 23:08:28 +0000
Message-ID: <222423.c1482026993@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1482026993
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, our current approach doesn't scale to multiple snapshots due to
the external dependencies and size of the package tree. We could maybe
support an additional major/minor release, but how useful would this be?
For an external dependee (i.e., other nix pkgs depending on an old R) is
all that comes to mind, and maybe we can deal with that when it's needed.
