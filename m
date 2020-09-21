From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Mon, 21 Sep 2020 08:44:43 +0000
Message-ID: <97781.c695983454@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-695983454
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think `propagatedBuildInputs` will not work either, since it will not make the node plugin available in the global environment at runtime. You'll have to patch the plugin.

I've wanted some way to automate this for quite a while. We could specify inputs for plugins, and then generate some vimscript to set up `PATH` etc. But for now, we don't have such a mechanism and I probably won't get around to implementing it.
