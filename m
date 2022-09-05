From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 11:09:45 +0000
Message-ID: <189582.c1236858171@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1236858171
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 Is it possible you monkey patched the wrong module (i.e. the original build in `./src/.libs` instead of the final one in `./`)? That might solve the loop issue even without backdating the timestamp.

I've added a commit to that effect here, but since CI passes *before* this change it is just a stab in the dark.
