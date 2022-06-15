From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 15 Jun 2022 17:49:48 +0000
Message-ID: <176152.c1156762806@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1156762806
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the file in the Nixpkgs src has one name (with .sh) and the file "installed" as part of the built wrapper has a different name (still with .sh). I get it when we strip the .sh on install (e.g. installing something to `bin/`) but I don't get why for something very internal like this.

I also don't understand why anything is called "local". What does "local" mean here?

Finally, I don't like the use of "clang" because this applies equally well to any compiler that would accept `-target`. Just as we renamed the variables in bash to get rid of "clang" we should also rename the file to get rid of "clang".
