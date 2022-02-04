From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Fri, 04 Feb 2022 18:10:44 +0000
Message-ID: <158070.c1030230518@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1030230518
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed there's at least 1 python file in https://github.com/gnuradio/gnuradio/tree/maint-3.8/gr-zeromq/python/zeromq in the `maint-3.{8,9,10}` branches that `import zmq`. This issue should be reported upstream, or could it be that this is not a required dependency, but an optional one for only some flowgraphs? I might not be accurate with the terminology so I apologize in advance.
