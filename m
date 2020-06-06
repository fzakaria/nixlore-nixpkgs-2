From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.8.0 -> 2.8.1
Date: Sat, 06 Jun 2020 20:52:52 +0000
Message-ID: <89696.c640116724@nixpkgs.nixlore.dev>
In-Reply-To: <89696@nixpkgs.nixlore.dev>
References: <89696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89696#issuecomment-640116724
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this update should be fixed up manually because we should switch back to `fetchPypi` now that https://github.com/buildbot/buildbot/pull/5322 has been fixed.

Also, automated updates are not that great for buildbot in general because the plugins don't get updated.
