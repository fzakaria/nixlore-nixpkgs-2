From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt: doesn't pass tests after latest version bump
Date: Sun, 06 Dec 2020 23:02:02 +0000
Message-ID: <104429.c739580142@nixpkgs.nixlore.dev>
In-Reply-To: <104429@nixpkgs.nixlore.dev>
References: <104429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104429#issuecomment-739580142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The perceived nondeterminism of the test may have been caused by the presence of `noatime` mount options on some/most of the builders.
I've proposed to remove atime-dependent assertions in #106113 and upstream (linked from there)
