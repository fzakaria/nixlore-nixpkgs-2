From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 17 Jul 2020 23:45:19 +0000
Message-ID: <93327.c660383228@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-660383228
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point of view is that **if** there still are good use cases for Lua 5.0, Python 3.6, etc. we should have them as attributes in the _current_ nixpkgs repo.  That way they will be comfortable to use, security problems will be easier to fix on those packages, etc.  (Say, we probably won't build all pythonPackages with 3.6 on Hydra, but that's a tiny detail.)  Those versions were typically removed because no known person used them.
