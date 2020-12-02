From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBootstrapTools: set schedulingPriority
Date: Wed, 02 Dec 2020 19:58:44 +0000
Message-ID: <105699.c737461259@nixpkgs.nixlore.dev>
In-Reply-To: <105699@nixpkgs.nixlore.dev>
References: <105699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105699#issuecomment-737461259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit I don't understand how this should work.  I believe any channel won't advance until **all** builds in the corresponding evaluation finish (and the special subset succeeds).
