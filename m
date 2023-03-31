From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 02:53:14 +0000
Message-ID: <224008.c1491219252@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1491219252
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the completion lib hardcodes paths that it installs to, could we patch the paths to $PWD and then install them?
