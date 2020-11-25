From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Wed, 25 Nov 2020 22:13:04 +0000
Message-ID: <101821.c733968918@nixpkgs.nixlore.dev>
In-Reply-To: <101821@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#issuecomment-733968918
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to avoid wasting more combined reviewer/merger time on this I just removed the alias, as I said I didn't feel very strongly about it in the first place but wanted to better understand when to / not to add one (it seems like the guidelines are blurry though).

This should be ready to merge, as this was the last pending issue here.

(FYI the alias is still added in a commit and is then removed in the last commit of the branch. This is to make sure all commits evaluate cleanly, and to keep things working when e.g. bisecting.)
