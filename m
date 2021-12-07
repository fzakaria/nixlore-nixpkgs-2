From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.keymap.qwertz: reduce platforms in `tested`
Date: Tue, 07 Dec 2021 17:31:52 +0000
Message-ID: <147715.c988131337@nixpkgs.nixlore.dev>
In-Reply-To: <147715@nixpkgs.nixlore.dev>
References: <147715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147715#issuecomment-988131337
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.  All constituents succeeded, but the `tested` build itself... gets aborted whenever someone restarts it.  I don't know why this state happens sometimes.  Instead I just hastened with [another evaluation](https://hydra.nixos.org/build/160949937) 🤷🏽 

EDIT: ... which got failed by azerty very soon :-)  Let's hope that restarts will work OK this time.
