From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapt semantics of autopatchelfHook for single files
Date: Sun, 17 Apr 2022 20:16:42 +0000
Message-ID: <166118.c1100943256@nixpkgs.nixlore.dev>
In-Reply-To: <166118@nixpkgs.nixlore.dev>
References: <166118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166118#issuecomment-1100943256
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Updated with more comments. I could not resist the urge to generalize the code. Now paths can be folders and files. Both are handled transparently by a single new branch in the whole code. Could break code that used to pass files and relied on the fact that they were _ignored_. The fix is to not pass it anymore in that case.
