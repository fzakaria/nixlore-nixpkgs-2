From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Mon, 15 Feb 2021 18:45:16 +0000
Message-ID: <109370.c779395214@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-779395214
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley This is very interesting, thanks for the investigation! So if this PR causes problems, I think setting up EMACSNATIVELOADPATH at package install time is the only option. I think doing so is a good option even if it duplicates trampolines, and we can always try to remove duplication later with @tadfisher's idea.
