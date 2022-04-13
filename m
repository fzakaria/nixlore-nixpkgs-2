From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Wed, 13 Apr 2022 11:45:42 +0000
Message-ID: <157178.c1097954731@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1097954731
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated linphone and its dependencies to 4.4.1 (which is the latest stable as of writing), though that didn't fix the issue.
I also managed to build with debug symbols and pinned one of the segfaults I'm experiencing as coming from `lime` (**Li**nphone **m**edia **e**ncryption) the library we use for secure communications.

I don't know what's the problem yet and will keep investigating.
