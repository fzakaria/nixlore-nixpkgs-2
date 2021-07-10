From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 10 Jul 2021 15:58:58 +0000
Message-ID: <129506.c877660405@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877660405
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, confirmed.  Let's try it; the darwin problems will slow us down more anyway.  Looking at the changes, I think we can just take all the `staging` again.

It's interesting that running the command without the VM isolation succeeds for me, even if it's the identical `convert` binary (and fontconfig libs) that fails inside VM.  Perhaps it's about what's in `/etc/`.
