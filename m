From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Mon, 21 Mar 2022 12:30:00 +0000
Message-ID: <146275.c1073834143@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1073834143
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Existence of a collision shouldn't cause issues by itself, if the code is written reasonably.

The hash is used as a key to look up debug info, so a collision means that we get the wrong debug info.
