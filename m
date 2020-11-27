From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing the maintainer for google-chrome
Date: Fri, 27 Nov 2020 13:23:59 +0000
Message-ID: <105085.c734833385@nixpkgs.nixlore.dev>
In-Reply-To: <105085@nixpkgs.nixlore.dev>
References: <105085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105085#issuecomment-734833385
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen thanks for this issue and feel free to remove yourself as Chrome maintainer (I can merge the PR if you ping me).

> @primeos You maybe?

I can maintain it in the meantime. Or as noted in `google-chrome/default.nix`:
```
# Note from primeos: By updating Chromium I also update Google Chrome and
# will try to merge PRs and respond to issues but I'm not actually using
# Google Chrome.
```

I can help with / handle any issues/PRs. However, as I'm not using Google Chrome I might miss some run-time issues (I only perform very basic testing for each major release). For that reason I'd like to leave this issue open (at least for some time) in case anyone would like to fill that role (testing and keeping up with changes) and respond to / handle issues/PRs. I'd mainly like to avoid the testing part as I don't have a good setup for that.

So if someone(s) would like to help me maintain Chrome (mainly testing PRs, creating PRs to fix (GitHub) issues, and handling GitHub issues) that'd be very helpful :)
