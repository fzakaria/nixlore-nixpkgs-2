From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_ocamlPackages.camomile:_1.0.2_=E2=86=92_2.0.0?=
Date: Sun, 02 Apr 2023 14:16:45 +0000
Message-ID: <224318.c1493348237@nixpkgs.nixlore.dev>
In-Reply-To: <224318@nixpkgs.nixlore.dev>
References: <224318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224318#issuecomment-1493348237
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I attempted this last week and the issue is that Camomile 2.0 is quite different from previous versions. The only reason therefore we would add camomile 2 is if anybody is actually using it. I am not currently aware of any packages that require it.

The discussions do also mention that other users have been frustrated by this. Therefore I think it is best if we think of Camomile 2 as a new library, therefore we currently have no reason to add it.

What we really need are compatability patches for Camomile 1.0 so that we can use it with OCaml 5.
