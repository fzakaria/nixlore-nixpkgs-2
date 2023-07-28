From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix build with clang 16
Date: Fri, 28 Jul 2023 15:30:51 +0000
Message-ID: <245806.c1655890302@nixpkgs.nixlore.dev>
In-Reply-To: <245806@nixpkgs.nixlore.dev>
References: <245806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245806#issuecomment-1655890302
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffoscope failed to build on x86_64-darwin because one of its tested hanged, and I killed it. I don’t know if it’s related to running under Rosetta 2 or what the issue is.
