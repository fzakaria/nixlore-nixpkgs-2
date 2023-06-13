From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: 9.3.9.0 -> 9.4.3.0
Date: Tue, 13 Jun 2023 03:24:41 +0000
Message-ID: <237187.c1588465819@nixpkgs.nixlore.dev>
In-Reply-To: <237187@nixpkgs.nixlore.dev>
References: <237187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237187#issuecomment-1588465819
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Did the docs and bash output change + removed ?

I moved `$out/docs` to `$out/share/jruby/docs` which seems more common in nixpkgs. Let me know if you prefer the former, I don't mind reverting it.
Also, upstream removed jruby.bash.
