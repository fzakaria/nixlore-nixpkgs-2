From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 13:29:48 +0000
Message-ID: <149342.c987927542@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987927542
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah since you know a lot more about writing nice Perl than I do I changed it to your proposal ;)

Oh - I'm not sure about that. :)

Hm it seems that File::Spec::rel2abs doesn't resolve symlinks like Cwd::abs_path does, so it wouldn't work for `abs_path("/proc/1/exe")`.
