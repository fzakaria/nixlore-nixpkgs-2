From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Wed, 22 Sep 2021 09:38:02 +0000
Message-ID: <133537.c924756493@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-924756493
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000.
The branch is updated, all shell script messages are now performed with `echo`.  It is also rebased on top of current `nixos-unstable` commit.
I don't expect any functional changes or breakage due to the update, as it only affects diagnostic messages.  However, to rule out typos I rebuilt all affected packages (on NixOS unstable) and quickly tested the package again, with `foomatic-db-ppds/NEC/NEC-PinWriter_P6-necp6.ppd.gz` with printer "NEC PinWriter P5XL" (in NixOS 21.05), and the printer still prints as expected.
