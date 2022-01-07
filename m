From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Fri, 07 Jan 2022 09:53:42 +0000
Message-ID: <153788.c1007275629@nixpkgs.nixlore.dev>
In-Reply-To: <153788@nixpkgs.nixlore.dev>
References: <153788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153788#issuecomment-1007275629
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq I've explicitly disabled CGO (although not super important, mostly nice for running in containers from their release builds) and setup the GitSHA flags for etcd-proper. The only other thing they set is `-installsuffix=cgo`, but that's unnecessary after go1.10, so skipping here.
