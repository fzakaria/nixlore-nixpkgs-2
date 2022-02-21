From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Mon, 21 Feb 2022 11:06:37 +0000
Message-ID: <105221.c1046756414@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1046756414
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bojanrajkovic here you go: https://gist.github.com/xvello/09d8a2c5b5e1b7ee48dd744658298817

The agent is the only containers I run, so I didn't set up the podman integration, but it should work OK by mounting the right socket, as described in the documentation.
