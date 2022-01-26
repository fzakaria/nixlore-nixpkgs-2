From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 26 Jan 2022 16:53:53 +0000
Message-ID: <156858.c1022392657@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1022392657
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Not sure about the fix for the sway test. I don't see that sway strictly needs polkit, but the tests are not working without it. But maybe it's something in the tests requiring it?
