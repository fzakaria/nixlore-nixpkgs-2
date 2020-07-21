From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Tue, 21 Jul 2020 18:13:04 +0000
Message-ID: <93327.c662023548@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-662023548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They could.  Well, it's not as simple due to many "packages" being involved in the dependency graph, but some variants of this are not difficult.  If there's a good use case for some old versions, we just bring them to current NixPkgs, because it's easier to manage.  EDIT: well, Flakes will be a comfortable way, too, IIRC.
