From: "fulafisken" <fulafisken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Thu, 05 Sep 2024 08:28:03 +0000
Message-ID: <223151.c2330919000@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2330919000
X-GitHub-Login: fulafisken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I once had this issue on an archlinux machine, it had somehow not generated the locale-files properly in an update. Running the command locale-gen solved the problem for me in this case.
