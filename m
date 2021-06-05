From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `import lldb` in lldb anymore
Date: Sat, 05 Jun 2021 22:58:38 +0000
Message-ID: <125183.c855307201@nixpkgs.nixlore.dev>
In-Reply-To: <125183@nixpkgs.nixlore.dev>
References: <125183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125183#issuecomment-855307201
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`script import lldb` is just executing the python expression `import lldb`, meaning you need to change PYTHONPATH`. I'll try and get a PR in for this soon.
