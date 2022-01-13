From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split2flac: broken (but not developed anymore, remove?)
Date: Thu, 13 Jan 2022 18:14:55 +0000
Message-ID: <154555.c1012388108@nixpkgs.nixlore.dev>
In-Reply-To: <154555@nixpkgs.nixlore.dev>
References: <154555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154555#issuecomment-1012388108
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. I opened the above mentioned PR to address this issue. In the PR I made an alias for split2flac that throws a message ecouraging the use of `shntool` or to help package the `unflac` library.

A review is welcomed ;)
