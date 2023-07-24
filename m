From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 21:04:45 +0000
Message-ID: <241558.c1648611210@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1648611210
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this pr, with a few squashes, looks good! Thank you so much @happysalada for being such a champ in pushing this though.

Once some time when I'm back in civilization I will do a pr to bump gradio to handle the cyclical depdendency on gradio-client introduced in the latest version, and try to hoist the conftest network xfail code to a drop-in check hook.

Edit: also, see https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1272750995 which for some reason does not show up on the timeline?
