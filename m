From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sun, 27 Sep 2020 02:02:52 +0000
Message-ID: <98866.c699572926@nixpkgs.nixlore.dev>
In-Reply-To: <98866@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#issuecomment-699572926
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At last: for some reason this bit won't work
> 
> checkInputs = [ pytestCheckHook ];
> 
> It says : "error: undefined variable 'pytestCheckHook'"

looks like I forgot to re-add it when i was reformatting the inputs, I adjusted the original comment
