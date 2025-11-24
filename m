From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Mon, 24 Nov 2025 11:50:41 +0000
Message-ID: <94011.c3570416514@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3570416514
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azey7f: Thanks for taking the time to reply, much appreciated.

I booted up a system running a DHCP client, and now see (and recall from before) that the workaround does not work for it, but I did not have time to track down the reason back when adopting it. So I've been happy with it on systems that use static network configuration only...

I fully agree that being able to set the *static* hostname to a FQDN is desirable, and that it would also be desirable to be able to make it so that DHCP would *not* override it.
