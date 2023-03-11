From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix build by downgrading maxima to 5.45
Date: Sat, 11 Mar 2023 19:57:59 +0000
Message-ID: <220559.c1465000400@nixpkgs.nixlore.dev>
In-Reply-To: <220559@nixpkgs.nixlore.dev>
References: <220559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220559#issuecomment-1465000400
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does downgrading maxima by overriding the 5.46 derivation (instead of copying) work? If so, that might be a better approach since maxima is not upgraded that often. I will experiment here.

It should work in principle, but since #220560, one would e.g. have to re-add that patch. In general, I am happy to switch to overriding the existing derivation instead of copying the file; I only went ahead with this approach as that is what was done in #57126.
