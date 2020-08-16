From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.haskell-shellFor no longer works
Date: Sun, 16 Aug 2020 12:46:22 +0000
Message-ID: <94274.c674522397@nixpkgs.nixlore.dev>
In-Reply-To: <94274@nixpkgs.nixlore.dev>
References: <94274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94274#issuecomment-674522397
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this fail is, that we currently have a jailbreak for constraints-extras, that apparently does not get applied to the src how this test uses it.

Not sure how to proceed here, though. We can wait for upstream to react to my issue (potentially disabling the test for a while) or simply change the test to use any other package (apparently this doesn‘t test any constraints-extras specific stuff)?
