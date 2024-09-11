From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd cannot update its config
Date: Wed, 11 Sep 2024 11:35:49 +0000
Message-ID: <158497.c2343414183@nixpkgs.nixlore.dev>
In-Reply-To: <158497@nixpkgs.nixlore.dev>
References: <158497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158497#issuecomment-2343414183
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're 2.5 years after I reported this issue.

My POV:
An app best understands its own state and should be able to control it.
I see no point in another tool (like Nix) trying to chase after it and taking years to come up with another solution.
Hence my original question on how this is handled for e.g. NetworkManager.
Overall, this is a design problem with Unixy systems where apps are not self-contained and non-volatile. If this were, say, a desktop app that has its own space for local config, such as XDG config directories, it would be no deal.
So, is there some option to say "this file/directory can be mutated by this app"?
