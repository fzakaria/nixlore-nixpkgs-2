From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openttd: add some missing dependencies
Date: Tue, 08 Aug 2023 03:03:46 +0000
Message-ID: <247671.c1668836722@nixpkgs.nixlore.dev>
In-Reply-To: <247671@nixpkgs.nixlore.dev>
References: <247671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247671#issuecomment-1668836722
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the insights. I've removed lzo again and agree with allegro. And :+1: for harfbuzz, that seems fix to the the errors finding "SSE" which is totally obvious. :eyes:

All other dependencies were added since the configure phase was complaining about it. Have another look and if you agree I'll squash the commits and merge. Thanks a lot!
