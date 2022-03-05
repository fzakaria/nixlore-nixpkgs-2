From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Sat, 05 Mar 2022 11:46:32 +0000
Message-ID: <162538.c1059748888@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1059748888
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I disabled all tests related to KernelPCA and a few other ones.
> 
> @DavHau I don't think simply disabling the tests is really an option here. These are crashers, which suggest a serious problem with the built extension. It could potentially even be a security issue to allow it to be released like this.

Thanks for the information. I currently don't have the capacity to tinker any more with this.
