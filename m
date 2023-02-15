From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Wed, 15 Feb 2023 13:48:07 +0000
Message-ID: <211867.c1431397938@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1431397938
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error of libtinfo5 is back. I also found that this error is available in the compiled binary provided in Scilab website. so I do not think this is a packaging problem. It is a Scilab bug.
> 
> I tried to check this bug is also available in NixOS or it is only available in Debian, but in NixOS installed on a virtual machine, it completely does not run! ![نماگرفت از 2023-02-15 17-15-08](https://user-images.githubusercontent.com/50908329/219044239-1581f9df-33fc-427e-8823-8d09b540625e.png)
> 
> Thank you for your efforts.

Indeed, you need to set `isNixOS` to true for it to run on NixOS.
