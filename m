From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Disable bash tracing
Date: Tue, 07 Dec 2021 13:14:19 +0000
Message-ID: <147498.c987914990@nixpkgs.nixlore.dev>
In-Reply-To: <147498@nixpkgs.nixlore.dev>
References: <147498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147498#issuecomment-987914990
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually.. I hate to be indecisive like this but maybe this is better as an option under security.acme.certs? In your PR description you point out the difficulty debugging if theres many acme clients. If its under the submodule options, that can be solved here too :)
