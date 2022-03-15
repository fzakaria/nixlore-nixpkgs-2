From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Tue, 15 Mar 2022 11:00:52 +0000
Message-ID: <153072.c1067848342@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1067848342
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Awesome, thanks for you work! I squashed it to my branch . The only thing was not sure about is the removal of the `nxserver` wrapper, but it seems to work.

@austinbutler For me the last changes seem to work fine, they include the changes by @talyz. However I'm using X11 so there could be a difference there. Did it work with an earlier commit? If so could you try reinstating the `nxserver` wrapper that was removed? Its been a while since I straced everything so I cant remember if it was required or a left over attempt to get stuff working.
