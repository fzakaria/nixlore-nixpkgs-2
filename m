From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 27 Jan 2023 22:44:25 +0000
Message-ID: <194634.c1407160402@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1407160402
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rrbutani
> 
> > > Is there a reason for this pull request to be a draft?
> > 
> > 
> > It is a bit complicated, complex and it still does not compile all tier-1 architectures.
> 
> I believe this PR is ready to be reviewed. Can you remove the draft status? I understand that it's not 100% completed, but it's close enough (I believe, based on my undestanding of this thread).
> 
> Personally I really want this PR to be merged (in my case because of Zig), and I know many people IRL that feel similar. Since almost all issues are resolved, I believe it shouldn't be a draft (for example, #209536 is not a draft).

For Zig, I think we need assistance from the darwin maintainers, since (last time I tried) I ran into errors in rrbutani's #191152, and even applying the fix there didn't help (?).
