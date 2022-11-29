From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] hypnotix: Fix launching with mpv 0.35.0
Date: Tue, 29 Nov 2022 07:25:19 +0000
Message-ID: <203563.c1330194431@nixpkgs.nixlore.dev>
In-Reply-To: <203563@nixpkgs.nixlore.dev>
References: <203563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203563#issuecomment-1330194431
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some noise in https://github.com/linuxmint/hypnotix/issues/254.

For the `fix-deprecated-mpv-detach-destroy.patch`, I believe when I want to PR to upstream I want to do a full sync with https://github.com/jaseg/python-mpv/blob/main/mpv.py but I am too lazy to know [what is changed](https://github.com/jaseg/python-mpv/commits/main/mpv.py) and when is [the good time](https://github.com/jaseg/python-mpv/issues?q=Testsuite+failures+with+mpv+0.35) to do that and mint don't have libmpv.so.2 yet.
