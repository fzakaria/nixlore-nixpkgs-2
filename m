From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt515.qtwebkit: unbreak
Date: Tue, 01 Dec 2020 08:59:01 +0000
Message-ID: <104474.c736324688@nixpkgs.nixlore.dev>
In-Reply-To: <104474@nixpkgs.nixlore.dev>
References: <104474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104474#issuecomment-736324688
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that wkhtmltopdf should not be using the general qtwebkit as it maintains its own set of patches. PR #96379 fixes this.
