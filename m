From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 28 Mar 2022 06:58:21 +0000
Message-ID: <161098.c1080269994@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1080269994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This should have been brought up during the RFC discussion; it is too late now)
> But I'm sure someone's now going to point me to a package that is unfree but compiled from source sob

Well sure, any package built from source code whose license forbids redistribution of binaries.

Everybody assumes that `meta.license` specifies the license of the source code from which the package is built.  Maybe we should just codify that and add a list of licenses applicable to any not-built-from-source components; if the list is empty then there are no known not-built-from-source components.
