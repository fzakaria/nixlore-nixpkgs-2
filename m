From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.13.1 -> 0.14.0, phoc: 0.8.0 -> 0.9.0
Date: Fri, 29 Oct 2021 23:55:01 +0000
Message-ID: <143726.c955105455@nixpkgs.nixlore.dev>
In-Reply-To: <143726@nixpkgs.nixlore.dev>
References: <143726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143726#issuecomment-955105455
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you read the Patches that are merged upstream but not yet in a released version section?

Oh wow, I missed that and the launch splash still worked (and yes, it does hide successfully). I'll take a look at whether those patches can be applied cleanly.

Edit: Apparently I was blind and it only relates to XWayland which is why it worked for me with Wayland apps. I'll add those patches in a sec.
