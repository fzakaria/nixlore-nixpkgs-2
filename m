From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.copilot-lua: init at 2022-12-20
Date: Sun, 25 Dec 2022 23:32:19 +0000
Message-ID: <207709.c1364754037@nixpkgs.nixlore.dev>
In-Reply-To: <207709@nixpkgs.nixlore.dev>
References: <207709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207709#issuecomment-1364754037
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

considering the vimPlugins have been updated 2 days ago, I think you could just keep the copilot-lua addition commit and ditch the 2 update ones (useless churn). I haven't tested the plugin but doesn't it need curl or some tool to communicate with the api ? does it rely on luv ?
