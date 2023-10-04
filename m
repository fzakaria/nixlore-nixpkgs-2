From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 04 Oct 2023 18:59:09 +0000
Message-ID: <259040.c1747468142@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1747468142
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d like to see the clang 16 bump for Darwin make it for 23.11. The cross stuff would also be a nice bonus. I don’t know how realistic the stdenv stuff is. I’ve been working on it since May, and the update PR has been open since July, but there’s still breakage to fix.

If it the bump doesn’t make 23.11, it can slip to 24.05, but then the plan would be to bump it again to clang 18 in 24.11 (to put Darwin on an annual update cycle). Going to clang 17 for 24.05 isn’t really an option currently because (as far as I know) libc++ 17 dropped support for the 10.12 SDK and requires 10.13.
