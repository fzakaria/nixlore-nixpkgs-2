From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/pam: add fingerprint auth ordering
Date: Sat, 20 May 2023 14:39:11 +0000
Message-ID: <229803.r1435413348@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803#pullrequestreview-1435413348
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you a lot for the very interesting test, but it's only testing the contents of the document, it's not testing whether you can still login with password or fingerprint in the right order, take a look to the other PAM tests like the ZFS key one, which goes ahead and tries to login, etc. Do you think it's possible to have such a test?
This test does not test the functionality "can I still login into my system" beyond poking around PAM impl details, I believe?
