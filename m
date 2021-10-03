From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Sun, 03 Oct 2021 14:19:55 +0000
Message-ID: <136998.c932961167@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-932961167
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just thought I'd mention I have one here that I'm using:
https://github.com/vs49688/nix-repo/blob/master/pkgs/jdownloader/default.nix

* With custom patches to make it use the XDG_* dirs instead of trying to write to its local directory.
* I've also been in contact with Daniel (jiaz) from JDownloader in order to get something proper implemented in regards to this (JD Ticket #ADF-935-28292). He explicitly asked to hold off on packaging until he can get proper handling in place, but can't give an ETA:

```
Thanks again for detailed feedback :)
I will setup a VM and try to get familiar with it, so I can test my changes :)
But I can't promise when I will find time, how fast I will be.

I will ping you when there is progress/are questions, okay?

daniel


Ticket Details
Ticket ID: ADF-935-28292
Department: Development
Type: Issue
Status: Todo
Priority: Low

Support Center: https://support.jdownloader.org
```
