From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flamenco, flamenco: init at 3.5
Date: Wed, 24 Apr 2024 09:48:26 +0000
Message-ID: <260812.c2074550795@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812#issuecomment-2074550795
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador I've made a lil patch as an alternative to the local_manager_storage_path dilemma. 
https://github.com/the-furry-hubofeverything/hubble-systems/blob/c2718ae0d0f93e1cffcb8cac90c2620d77a22caf/pkgs/flamenco/absolute-path-bypass.patch

I thought it made intuitive sense to override the normal function of finding a relative path from the executable if and only if the path is set to an absolute path. That way, it can retain its original intended portability and I don't have to implement an workaround in the module.

I'm not going implement it yet because I want to see what opinion upstream has about it, but it's another option.
