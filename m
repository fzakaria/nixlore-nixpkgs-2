From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.acme build broken
Date: Mon, 24 Oct 2022 09:22:28 +0000
Message-ID: <197513.c1288717207@nixpkgs.nixlore.dev>
In-Reply-To: <197513@nixpkgs.nixlore.dev>
References: <197513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197513#issuecomment-1288717207
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, seems to be caused by some syscall blocking, likely from [this change](https://github.com/NixOS/nixpkgs/pull/191861/files#diff-f72bfee4e4288266759893ea9ae9b14380c9169157e61dae1a35132757b387e0R328). I had no problem with the test suite at the time however. Both lego and minica are having issues. Will investigate further.
