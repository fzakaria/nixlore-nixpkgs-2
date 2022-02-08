From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.twisted: 21.7.0 -> 22.2.0
Date: Tue, 08 Feb 2022 23:33:50 +0000
Message-ID: <158622.r876768869@nixpkgs.nixlore.dev>
In-Reply-To: <158622@nixpkgs.nixlore.dev>
References: <158622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158622#pullrequestreview-876768869
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks reasonable to me.  There were no significant dependency changes in Twisted between 21.7.0 and 22.1.0.  Python 3.10 support was officially added - which I think makes no difference here - and some dependencies had their version constraints adjusted (but I think *none* of these adjustments affect Linux runtime, only test time or Windows runtime or other things like building the documentation).

I will point out that 22.2.0 had a pre-release this morning and is also includes a security fix so I guess we'll want to update again in a week or so when that release is finalized.

Reviewed-by: exarkun <exarkun@users.noreply.github.com>
