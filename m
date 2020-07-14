From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Tue, 14 Jul 2020 08:51:45 +0000
Message-ID: <89806.c658058664@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-658058664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great to hear! I just updated the documentation to note that `selfservice` should only be used currently with `citrix_workspace_20_06_0`.

Unfortunately, I found another issue: `gst-plugins-base` (we need `libgstapp-0.10`) is deprecated (#39975). I'm currently looking for a solution and will push this to the PR's branch.

After that I'd ask you to do a final review to make sure we didn't miss anything and then we can finally merge this and resolve this issue.
