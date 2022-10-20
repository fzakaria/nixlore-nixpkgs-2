From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Oct 2022 16:44:43 +0000
Message-ID: <155851.c1285859693@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1285859693
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cl-async-base and cl-async-util are both defined in cl-async.asd, not in their own .asd files. They're "private" packages, internal to cl-async, and shouldn't really be exposed as top-level. See the discussion in #196818 .
