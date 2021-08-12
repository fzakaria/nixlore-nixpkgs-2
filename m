From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Added checks for new addon behaviour since v91
Date: Thu, 12 Aug 2021 11:12:31 +0000
Message-ID: <133504.r728470868@nixpkgs.nixlore.dev>
In-Reply-To: <133504@nixpkgs.nixlore.dev>
References: <133504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133504#pullrequestreview-728470868
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I will bump firefox-esr

That's honestly not up to you, leave that to us maintainers, please.


> a mistake by a previous committer as firefox-esr-wayland is v91.

The sole reason I created `firefox-esr-wayland` based on 91esr is that I didn't want to introduce this on old 78esr, which I never actually tested on wayland. I'm much more confident in 91 for this and there didn't need to be any backward compat, because it was newly introduced.
