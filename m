From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Fri, 08 Oct 2021 12:16:07 +0000
Message-ID: <140970.c938595460@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-938595460
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, building again and testing.

@vcunat it seems the queue of darwin builds is completely stuck. Could this be related ?
I'm considerting merging this on master. Let me know if you think this should rather go to staging. (basically nothing builds for me since lots of stuff depend on git, and the build completely hangs without information).
