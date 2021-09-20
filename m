From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible broken due to cffi package mismatch
Date: Mon, 20 Sep 2021 18:08:18 +0000
Message-ID: <138715.c923158335@nixpkgs.nixlore.dev>
In-Reply-To: <138715@nixpkgs.nixlore.dev>
References: <138715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138715#issuecomment-923158335
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported `ansible_2_11` in #138355, please use it directly from the release branch instead of picking it from unstable. I'll try to keep it updated consistently.

Other than that I can't reproduce your issue.
