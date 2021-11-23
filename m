From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Tue, 23 Nov 2021 11:29:13 +0000
Message-ID: <145952.c976423709@nixpkgs.nixlore.dev>
In-Reply-To: <145952@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#issuecomment-976423709
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It's also possible to implement this fairly efficiently.

It will not be as efficient as a dedicated implementation though, so this PR is worth resuming.

@Infinisil  While duplication of logic in itself isn't great, we can take advantage of it in the tests, by writing equivalences that should hold and testing those equivalences against a set of inputs (partly generated).
