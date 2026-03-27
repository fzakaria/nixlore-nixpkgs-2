From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update glibcLocales more often?
Date: Fri, 27 Mar 2026 16:58:50 +0000
Message-ID: <202548.c4143989052@nixpkgs.nixlore.dev>
In-Reply-To: <202548@nixpkgs.nixlore.dev>
References: <202548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202548#issuecomment-4143989052
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @trofi pointed out, this is too intertwined with the rest of the code. Updating to new minors can be a hassle though if some details in the C headers that too much software relies on in some way changes.

There was no reply to the question asked?
If so, I'm considering to close as won't-fix since this is not actioanble to us. And the only thing that would change is that we need to update the patchset which we already do when we have a reason.
