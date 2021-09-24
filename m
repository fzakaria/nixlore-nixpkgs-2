From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 12:29:30 +0000
Message-ID: <139294.r763019733@nixpkgs.nixlore.dev>
In-Reply-To: <139294@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#pullrequestreview-763019733
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As far as I can tell, `drat-trim` is only needed for the tests.
Also, the test output complains about having to skip some tests because of missing `7z` and also because of something called `drabt` missing, which I can't figure out.
