From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: fix for #138376
Date: Thu, 23 Sep 2021 13:02:37 +0000
Message-ID: <138462.c925795957@nixpkgs.nixlore.dev>
In-Reply-To: <138462@nixpkgs.nixlore.dev>
References: <138462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138462#issuecomment-925795957
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this does not work. GLibc is already in propagatedBuildInputs and adding it to native build inputs changes nothing, at least for me. For me it seems it's looking for a linker, as a run-time dependency (but it wouldn't be first time I'm misreading error messages). I wonder why it compiled before but stopped now?
