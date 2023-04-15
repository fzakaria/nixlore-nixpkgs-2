From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] functiontrace: init at 0.3.7
Date: Sat, 15 Apr 2023 04:27:32 +0000
Message-ID: <222970.c1509498066@nixpkgs.nixlore.dev>
In-Reply-To: <222970@nixpkgs.nixlore.dev>
References: <222970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222970#issuecomment-1509498066
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I didn't realize you'd added this.  I do think it should behave a bit differently, so I want to figure out how to get a follow up PR in.

Maybe adding `functiontrace-server` to the path is sufficient?  It certainly works for the standard `functiontrace foo.py` invocations, and maybe `propagatedBuildInputs` is fine for `import functiontrace` support?

I updated #224570 to do that, but I'm not sure how to test the second piece.
