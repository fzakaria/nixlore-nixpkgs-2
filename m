From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: don't crash on :version command
Date: Fri, 09 Apr 2021 08:29:41 +0000
Message-ID: <118885.c816516413@nixpkgs.nixlore.dev>
In-Reply-To: <118885@nixpkgs.nixlore.dev>
References: <118885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118885#issuecomment-816516413
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, [this commit](https://github.com/qutebrowser/qutebrowser/commit/1a383bb6701ad497a9f7868d4b5f60fd99a4e98e) had fixed the problem, but I had to remove some tests changes, as they failed to apply.

But maybe the commit you used also fixes the problem in a different way.
