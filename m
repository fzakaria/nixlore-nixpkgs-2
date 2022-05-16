From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move dev things to extra output
Date: Mon, 16 May 2022 19:48:02 +0000
Message-ID: <170415.c1128069820@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415#issuecomment-1128069820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tcpreplay assumes that the header files and libs are relative to each other https://github.com/appneta/tcpreplay/blob/master/configure.ac#L650-L677= 

I don't really want to patch every user of libpcap or do I have the time right now.
