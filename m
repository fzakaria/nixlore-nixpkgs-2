From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: Add gpg/gpgme dependencies to fix smartcard usage
Date: Tue, 22 Dec 2020 01:04:11 +0000
Message-ID: <107122.c749279968@nixpkgs.nixlore.dev>
In-Reply-To: <107122@nixpkgs.nixlore.dev>
References: <107122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107122#issuecomment-749279968
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also add them to `thunderbird-bin`?

@taku0 Done, and it works for me as well.

I've also added a small refactoring commit sort the import lists, which should not change the eval.
