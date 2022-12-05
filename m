From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.10.8 pointer being freed was not allocated
Date: Mon, 05 Dec 2022 09:03:00 +0000
Message-ID: <202155.c1336985780@nixpkgs.nixlore.dev>
In-Reply-To: <202155@nixpkgs.nixlore.dev>
References: <202155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202155#issuecomment-1336985780
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to attach `lldb` to the process, type `continue` to let it run, and extract a backtrace when it crashes?
