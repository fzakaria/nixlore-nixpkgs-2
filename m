From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Fri, 22 Apr 2022 14:23:36 +0000
Message-ID: <168175.c1106568609@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1106568609
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otherwise is seems to be used fairly infrequently. @DavHau: you do a lot of parsing, string manipulation, and usage of regex, thoughts?

I use it on large amounts of small strings checking for a small number of infixes. I think a performance improvement would be great.
