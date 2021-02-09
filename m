From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: clean up plugin related code
Date: Tue, 09 Feb 2021 18:53:29 +0000
Message-ID: <112491.c776161781@nixpkgs.nixlore.dev>
In-Reply-To: <112491@nixpkgs.nixlore.dev>
References: <112491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112491#issuecomment-776161781
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well assert has some special syntax which avoids the braces in the following expression.
But `if then else` is a good suggestion. Its slightly more readable than using `seq` I think.
