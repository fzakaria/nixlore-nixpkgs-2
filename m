From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Thu, 03 Dec 2020 17:15:42 +0000
Message-ID: <105799.c738150095@nixpkgs.nixlore.dev>
In-Reply-To: <105799@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#issuecomment-738150095
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure we should backport such major change to a stable version. Big Sur has probably more bugs and telling them to use the unstable channel until 21.XX is out is probably less hassle.

I think there's enough value in having a stable branch which can be pinned by projects and have those projects still be usable on Big Sur to justify this backport.
