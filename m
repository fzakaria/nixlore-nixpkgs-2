From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin should not pull in Ruby, Python and Java unconditionally
Date: Fri, 21 Apr 2023 21:27:58 +0000
Message-ID: <227366.c1518350836@nixpkgs.nixlore.dev>
In-Reply-To: <227366@nixpkgs.nixlore.dev>
References: <227366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227366#issuecomment-1518350836
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Suggestion:
>
>   * make python, ruby and java configurable [the latter should probably default to false]
>   * provide a munin-minimal package that has all three disabled

As long as the out-of-the-box experience is good (no broken plugins by default), and the module docstrings indicate how to get the full featured munin (if the default is stripped down) -- or the inverse.

> I can probably create a PR for this.

:+1:
