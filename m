From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Sun, 24 Oct 2021 11:44:11 +0000
Message-ID: <141684.c950309113@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-950309113
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it occurs to me, it is the same problem as the rust executable. It appears to be a compilation problem. The compilation process should produce an executable but produces `data`. Checking with `file` that is the format that the problematic dylib file outputs.
