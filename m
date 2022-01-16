From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: throw vs assert in packages
Date: Sun, 16 Jan 2022 13:55:42 +0000
Message-ID: <154292.c1013880814@nixpkgs.nixlore.dev>
In-Reply-To: <154292@nixpkgs.nixlore.dev>
References: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292#issuecomment-1013880814
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, using `||` here is a cute trick, can we package that up into a function? Maybe even change `assertMsg` to use that?
