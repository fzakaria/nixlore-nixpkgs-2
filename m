From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: surf: Functionality reliant on WebKitWebExtension broken
Date: Sat, 05 Mar 2022 05:30:56 +0000
Message-ID: <162727.c1059695075@nixpkgs.nixlore.dev>
In-Reply-To: <162727@nixpkgs.nixlore.dev>
References: <162727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162727#issuecomment-1059695075
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The “offending” commit seems to be [7ea0c2f7f8c5cc4616d8dc0676f7b4b59351667b](https://git.suckless.org/surf/commit/7ea0c2f7f8c5cc4616d8dc0676f7b4b59351667b.html) which introduced pipe-based communication with the WebKitWebExtension.
