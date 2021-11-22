From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable tests
Date: Mon, 22 Nov 2021 15:54:23 +0000
Message-ID: <144762.c975666523@nixpkgs.nixlore.dev>
In-Reply-To: <144762@nixpkgs.nixlore.dev>
References: <144762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144762#issuecomment-975666523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's quite confusing to me, as I only saw it ever declared as a `static` function and used within the same file (even without taking address of the function).  I might suspect some LTO bug/magic or something.
