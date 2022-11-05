From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.12 -> 1.9.12p1
Date: Sat, 05 Nov 2022 14:28:37 +0000
Message-ID: <199651.c1304557146@nixpkgs.nixlore.dev>
In-Reply-To: <199651@nixpkgs.nixlore.dev>
References: <199651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199651#issuecomment-1304557146
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, 22.05 is still on 1.9.10 + the recent CVE patch. I wanted to backport this to 22.05 so that our version number better represented the status of the package, but given that it's a security no-op (the CVE fix patch is already applied) I won't bother.
