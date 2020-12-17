From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Thu, 17 Dec 2020 19:29:14 +0000
Message-ID: <107028.c747650831@nixpkgs.nixlore.dev>
In-Reply-To: <107028@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#issuecomment-747650831
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I don't know what the policy is about duplicating python packages in full vs overriding, cc @jonringer ?

deep_merge and bc-python-hcl2 are not in nixpkgs, so they should go with other python modules.

In any case, you should try to run tests. If you leave `doCheck = false`, please also leave a comment explaining why it's not possible to run the tests.
