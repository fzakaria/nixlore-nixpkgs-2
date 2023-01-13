From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2206 ->
Date: Fri, 13 Jan 2023 04:44:57 +0000
Message-ID: <210486.c1381309786@nixpkgs.nixlore.dev>
In-Reply-To: <210486@nixpkgs.nixlore.dev>
References: <210486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210486#issuecomment-1381309786
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first `curl` request in the script fails. If I replicate the request with `curl --http1.1` it works. Probably a VMware bug then.
